// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc
import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import crypto from 'node:crypto';
import path from 'node:path';
import vm from 'node:vm';
import {fileURLToPath} from 'node:url';
const root=fileURLToPath(new URL('..',import.meta.url));
const read=name=>fs.readFileSync(path.join(root,name),'utf8');
const api=globalThis.SolstoneI18nBundles.browser;
const cases=JSON.parse(read('i18n/generated/cases.json')).cases;
test('source identities, generated runtime, manifest resources and adapter contracts agree',()=>{
 const sourceIds=[...read('i18n/catalog/source/en-US.ftl').matchAll(/^(browser\.[\w.]+) =/gm)].map(m=>m[1]).sort();
 assert.ok(sourceIds.length>0);
 assert.deepEqual([...api.messageIds].sort(),sourceIds);
 assert.deepEqual([...globalThis.SolstoneI18n.ids].sort(),sourceIds);
 assert.deepEqual([...new Set(cases.map(c=>c.message_id))].sort(),sourceIds);
 const snapshot=JSON.parse(read('i18n/generated/snapshot.json'));
 for(const [name,hash] of Object.entries(snapshot))assert.equal(crypto.createHash('sha256').update(fs.readFileSync(path.join(root,name))).digest('hex'),hash,name+' needs regeneration');
 const manifest=JSON.parse(read('extension/manifest.json'));
 const messages=JSON.parse(read(`extension/_locales/${manifest.default_locale}/messages.json`));
 for(const field of [manifest.name,manifest.description,manifest.action.default_title])assert.ok(messages[field.slice(6,-2)],field);
});
test('classic script renders every emitted contract without a module loader',()=>{
 const context=vm.createContext({Intl});
 vm.runInContext(read('extension/i18n/catalog.js'),context);
 const classic=context.SolstoneI18nBundles.browser;
 const eligible=cases.filter(c=>c.target==='classic');assert.ok(eligible.length>0);
 const myNumber=new Intl.NumberFormat('my-u-nu-latn');
 const expectedClassic=c=>{
  let expected=c.logical_expected;
  if(c.locale==='my'){
   for(const value of Object.values(c.inputs)){
    if(typeof value==='number')expected=expected.replaceAll(`\u2068${value}\u2069`,`\u2068${myNumber.format(value)}\u2069`);
   }
  }
  return expected.replace(/[\u2068\u2069]/g,'');
 };
 for(const c of eligible)assert.equal(classic.render(c.locale,c.message_id,Object.entries(c.inputs),{useIsolating:false}),expectedClassic(c),`${c.locale}/${c.message_id}`);
});
test('English parity is explicit and does not strip isolation from future callers',()=>{
 const id='browser.failure.raw',args=[['raw','العربية <test>']];
 assert.equal(api.render('en-US',id,args,{useIsolating:false}),'something went wrong: العربية <test>');
 assert.equal(api.render('en-US',id,args),'something went wrong: \u2068العربية <test>\u2069');
 assert.throws(()=>api.render('en-US',id,args,{useIsolating:'false'}));
 assert.throws(()=>api.render('en-US',id,[]));
});
test('Korean keeps a value and its ending in one word; other languages and right-to-left names keep the marks',()=>{
 const shown=(lang,text)=>{
  const context=vm.createContext({Intl,navigator:{languages:[lang],language:lang},SolstoneI18nBundles:{browser:{render:()=>text}}});
  vm.runInContext(read('extension/i18n/contracts.js')+';'+read('extension/i18n/index.js'),context);
  return context.SolstoneI18n.t('browser.options.remove');
 };
 const marked='\u2068Chrome\u2069에서 \u20685\u2069개월',hebrew='\u2068מחשב\u2069에서';
 assert.equal(shown('ko',marked),'Chrome에서 5개월');
 assert.equal(shown('ko',hebrew),hebrew);
 assert.equal(shown('de',marked),marked);
});

test('resolveLocale matches Simplified Chinese variants without capturing Traditional Chinese',()=>{
 const indexSource=read('extension/i18n/index.js');
 const contractsSource=read('extension/i18n/contracts.js');
 const packaged=new Set(['en-US','es-419','de','it','te','th','hi','my','zh-Hans','fr']);
 const resolve=(lang,available=packaged)=>{
  const context=vm.createContext({
   Intl,
   navigator:{languages:[lang],language:lang},
   SolstoneI18nBundles:{
    browser:{
     render(tag){
      if(!available.has(tag))throw new Error('Unknown locale: '+tag);
      return 'ok';
     }
    }
   }
  });
  vm.runInContext(contractsSource+';'+indexSource,context);
  return context.SolstoneI18n.locale;
 };
 for(const [input,expected] of [
  ['zh-Hans','zh-Hans'],
  ['zh-hans','zh-Hans'],
  ['zh-Hans-CN','zh-Hans'],
  ['zh-Hans-SG','zh-Hans'],
  ['zh-Hans-US','zh-Hans'],
  ['zh-Hans-MY','zh-Hans'],
  ['zh-Hans-HK','zh-Hans'],
  ['zh-Hans-TW','zh-Hans'],
  ['zh-CN','zh-Hans'],
  ['zh_CN','zh-Hans'],
  ['zh-SG','zh-Hans'],
  ['zh-MY','zh-Hans'],
  ['zh','zh-Hans'],
  ['zh-TW','en-US'],
  ['zh-HK','en-US'],
  ['zh-MO','en-US'],
  ['zh-Hant','en-US'],
  ['zh-Hant-TW','en-US'],
  ['zh-Hant-CN','en-US'],
  ['zh-Latn','en-US'],
  ['zh-TW-u-nu-hans','en-US'],
  ['zh-CN-u-ca-gregory','zh-Hans'],
  ['es-MX','es-419'],
  ['es-ES','es-419'],
  ['es','es-419'],
  ['de-AT','de'],
  ['it-CH','it'],
  ['fr-CA','fr'],
  ['hi-IN','hi'],
  ['te-IN','te'],
  ['th-TH','th'],
  ['my-MM','my'],
  ['en-GB','en-US'],
 ]){
  assert.equal(resolve(input),expected,input);
  assert.equal(resolve(input,new Set(['en-US'])),'en-US',input+' (en-US only)');
 }
 const resolveList=(langs,available=packaged,ui,override)=>{
  const context=vm.createContext({
   Intl,
   chrome:{i18n:{getUILanguage:()=>ui}},
   SOLSTONE_LOCALE:override,
   navigator:{languages:langs,language:langs[0]??''},
   SolstoneI18nBundles:{
    browser:{
     render(tag){
      if(!available.has(tag))throw new Error('Unknown locale: '+tag);
      return 'ok';
     }
    }
   }
  });
  vm.runInContext(contractsSource+';'+indexSource,context);
  return context.SolstoneI18n.locale;
 };
 assert.equal(resolveList(['my-MM','en-US'],packaged,'en-US'),'my');
 assert.equal(resolveList(['my-MM','en-US'],packaged,'en-US','en-US'),'en-US');
 assert.equal(resolveList(['en-US','my'],packaged,'en-US'),'en-US');
 assert.equal(resolveList(['my','de'],packaged,'de'),'de');
 assert.equal(resolveList(['my'],new Set(['en-US']),'en-US'),'en-US');
 for(const [langs,expected,avail] of [
  [['zh-TW','zh','en-US'],'en-US',packaged],
  [['zh-HK','zh-TW','zh','en-US'],'en-US',packaged],
  [['zh-MO','zh'],'en-US',packaged],
  [['zh-Hant','zh','de'],'de',packaged],
  [['zh-Hant-CN','zh','fr'],'fr',packaged],
  [['zh-Latn','zh','it'],'it',packaged],
  [['zh-TW','zh-u-ca-gregory'],'en-US',packaged],
  [['zh-u-ca-gregory'],'zh-Hans',packaged],
  [['zh-TW','zh-CN'],'zh-Hans',packaged],
  [['zh-CN','zh','en-US'],'zh-Hans',packaged],
  [['zh-TW','zh','en-US'],'zh-Hant',new Set([...packaged,'zh-Hant'])],
  [['hi-Latn'],'en-US',packaged],
  [['es-GQ'],'en-US',packaged],
  [['es-Cyrl-MX'],'en-US',packaged],
  [['en-GB','fr'],'en-US',packaged],
  [['id-ID','en-US'],'id',new Set(['en-US','id'])],
  [['in'],'id',new Set(['en-US','id'])],
  [['in-ID'],'id',new Set(['en-US','id'])],
  [['ms-MY','id-ID'],'id',new Set(['en-US','id'])],
  [['ms-MY'],'en-US',new Set(['en-US','id'])],
  [['ja'],'ja',new Set(['en-US','ja'])],
  [['ja-JP','en-US'],'ja',new Set(['en-US','ja'])],
  [['ja-Jpan-JP'],'ja',new Set(['en-US','ja'])],
  [['ja-Latn'],'en-US',new Set(['en-US','ja'])],
  [['ko'],'ko',new Set(['en-US','ko'])],
  [['ko-KR','en-US'],'ko',new Set(['en-US','ko'])],
  [['ko-Kore-KR'],'ko',new Set(['en-US','ko'])],
  [['ko-Latn'],'en-US',new Set(['en-US','ko'])],
  [['mr'],'mr',new Set(['en-US','hi','mr'])],
  [['mr-IN','en-US'],'mr',new Set(['en-US','hi','mr'])],
  [['mr-Deva-IN'],'mr',new Set(['en-US','hi','mr'])],
  [['mr-Latn'],'en-US',new Set(['en-US','hi','mr'])],
  [['hi-IN','mr-IN'],'hi',new Set(['en-US','hi','mr'])],
  [['vi'],'vi',new Set(['en-US','vi'])],
  [['vi-VN','en-US'],'vi',new Set(['en-US','vi'])],
  [['vi-Latn-VN'],'vi',new Set(['en-US','vi'])],
  [['tr-TR','vi-VN'],'vi',new Set(['en-US','vi'])],
  [['pt'],'pt-BR',new Set(['en-US','pt-BR'])],
  [['pt-BR'],'pt-BR',new Set(['en-US','pt-BR'])],
  [['pt-PT','en-US'],'pt-BR',new Set(['en-US','pt-BR'])],
  [['pt-AO'],'pt-BR',new Set(['en-US','pt-BR'])],
  [['pt-MZ'],'pt-BR',new Set(['en-US','pt-BR'])],
  [['pt-Cyrl'],'en-US',new Set(['en-US','pt-BR'])],
  [['pt-PT'],'en-US',new Set(['en-US'])],
 ]){
  assert.equal(resolveList(langs,avail),expected,langs.join(','));
 }
});

test('joinSentences uses no space for ja, zh-Hans, and zh-Hant and ASCII space elsewhere', () => {
  const copySource = read('extension/lib/env.js') + '\n' + read('extension/lib/copy.js');
  const runForLocale = (locale) => {
    const context = vm.createContext({
      Intl,
      SolstoneI18n: locale === undefined ? undefined : { locale, t: (id) => id },
    });
    if (locale === undefined) {
      // Load with a minimal t stub, then delete SolstoneI18n to test absent-global fallback.
      context.SolstoneI18n = { locale: 'en-US', t: (id) => id };
      vm.runInContext(copySource, context);
      delete context.SolstoneI18n;
    } else {
      vm.runInContext(copySource, context);
    }
    return context.SolstoneCopy.joinSentences;
  };
  for (const loc of ['zh-Hans', 'zh-Hant', 'ja']) {
    const join = runForLocale(loc);
    assert.equal(join(['A。', '', null, 'B。']), 'A。B。', loc);
    assert.equal(join(['', 'B。']), 'B。', loc);
  }
  for (const loc of ['en-US', 'th', 'my', undefined]) {
    const join = runForLocale(loc);
    assert.equal(join(['A。', '', null, 'B。']), 'A。 B。', String(loc));
    assert.equal(join(['', 'B。']), 'B。', String(loc));
  }
});

test('real catalog joins multi-sentence notes without ASCII space in zh-Hans and with space in en-US', async () => {
  const catalogSrc = read('extension/i18n/catalog.js');
  const contractsSrc = read('extension/i18n/contracts.js');
  const indexSrc = read('extension/i18n/index.js');
  const copySrc = read('extension/lib/env.js') + '\n' + read('extension/lib/copy.js');
  const hostsSrc = read('extension/lib/hosts.js');
  const statusSrc = read('extension/lib/status.js');
  const failuresSrc = read('extension/lib/failures.js');
  const disclosureSrc = read('extension/lib/disclosure.js');
  const popupViewSrc = read('extension/lib/popup_view.js');
  const actionsSrc = read('extension/lib/actions.js');
  const optionsSrc = read('extension/options.js');

  for (const [locale, expectedGap] of [['zh-Hans', ''], ['en-US', ' ']]) {
    // 1. Fresh VM for Copy.addHelp and popup_view leaveOutBlocked.
    const ctx = vm.createContext({
      Intl,
      URL,
      SOLSTONE_LOCALE: locale,
      navigator: { languages: [locale], language: locale, userAgent: 'Chrome/130' },
    });
    for (const src of [catalogSrc, contractsSrc, indexSrc, hostsSrc, copySrc, statusSrc, popupViewSrc]) {
      vm.runInContext(src, ctx);
    }
    assert.equal(ctx.SolstoneI18n.locale, locale);
    const Copy = ctx.SolstoneCopy;
    const t = ctx.SolstoneI18n.t;
    assert.equal(
      Copy.addHelp('chrome'),
      `${Copy.ADD_HELP}${expectedGap}${t('browser.copy.addhelpjoined', { browser: 'chrome' })}`,
    );

    const baseState = {
      ok: true,
      brand: 'chrome',
      consentAccepted: true,
      addSiteEligible: true,
      leftOutCapable: true,
      livePatterns: [],
      excludedHosts: [],
      appLeftOut: [],
      desktop: { screen: true, sites: 'needs_access' },
    };
    const sections = ctx.SolstonePopupView.arrange(
      { mark: 'healthy', kind: 'on', headline: 'ok', sub: '' },
      baseState,
      { ok: true, kind: 'web', host: 'example.com', origin: 'https://example.com' },
      {},
    );
    const pageSec = sections.find((s) => s.id === 'page');
    assert.equal(
      pageSec.note,
      `${Copy.desktopScreenOn}${expectedGap}${Copy.LEAVE_OUT_NEEDS_ACCESS}`,
    );

    // Empty pageNote + leaveOutBlocked leaves no leading space.
    const noScreenSections = ctx.SolstonePopupView.arrange(
      { mark: 'healthy', kind: 'on', headline: 'ok', sub: '' },
      { ...baseState, desktop: { screen: false, activity: false, sites: 'needs_access' } },
      { ok: true, kind: 'web', host: 'example.com', origin: 'https://example.com' },
      {},
    );
    assert.equal(noScreenSections.find((s) => s.id === 'page').note, Copy.LEAVE_OUT_NEEDS_ACCESS);

    // 2. Fresh VM for options.js Safari broad-access accessBody (3-part and 2-part allSitesFailed).
    for (const allSitesFailed of [false, true]) {
      const nodes = new Map();
      const makeNode = (id = '') => {
        const node = {
          id,
          hidden: false,
          disabled: false,
          checked: false,
          value: '',
          textContent: '',
          className: '',
          dataset: {},
          children: [],
          parentNode: null,
          addEventListener() {},
          setAttribute() {},
          removeAttribute() {},
          append(...kids) { this.children.push(...kids); },
          appendChild(kid) { this.children.push(kid); return kid; },
          replaceChildren(...kids) { this.children = [...kids]; },
          focus() {},
        };
        if (id) nodes.set(id, node);
        return node;
      };
      const optState = {
        ok: true,
        inst: '00112233-4455-6677-8899-aabbccddeeff',
        captureEpoch: 1,
        everConnected: true,
        connected: true,
        handshake: 'complete',
        brand: 'safari',
        platform: 'mac',
        hostCapture: 'permitted',
        hostDelivery: 'delivered',
        lease: { token: 't', freshnessMs: 10000 },
        consentAccepted: true,
        firstRunAnswered: true,
        agreementRules: 'safari',
        livePatterns: ['*://*/*'],
        allSitesRegistration: allSitesFailed ? 'failed' : 'registered',
        excludedHosts: [],
        appLeftOut: [],
        siteErrors: { registration: {}, enqueue: {} },
      };
      const optCtx = vm.createContext({
        Intl,
        URL,
        Promise,
        setTimeout,
        clearTimeout,
        SOLSTONE_LOCALE: locale,
        navigator: { languages: [locale], language: locale, userAgent: 'Safari/605' },
        document: {
          documentElement: { classList: { toggle() {}, add() {}, remove() {} }, lang: '' },
          getElementById(id) { return nodes.get(id) || makeNode(id); },
          createElement(tag) { return makeNode(tag); },
          querySelectorAll() { return []; },
          addEventListener() {},
        },
        window: { location: { hash: '' }, addEventListener() {} },
        chrome: {
          runtime: {
            getManifest: () => ({ version: '0.5.13' }),
            connect: () => ({ onMessage: { addListener() {} }, onDisconnect: { addListener() {} } }),
            sendMessage(msg, cb) {
              cb(msg?.cmd === 'getState' ? optState : { ok: true });
            },
            onMessage: { addListener() {} },
          },
          permissions: {
            getAll: async () => ({ origins: ['*://*/*'] }),
            request: async () => false,
            remove: async () => true,
          },
        },
      });
      for (const src of [
        catalogSrc, contractsSrc, indexSrc, hostsSrc, copySrc, statusSrc,
        failuresSrc, disclosureSrc, popupViewSrc, actionsSrc, optionsSrc,
      ]) {
        vm.runInContext(src, optCtx);
      }
      // Allow microtasks from init()/refresh() to settle.
      for (let i = 0; i < 6; i++) await Promise.resolve();
      assert.equal(optCtx.SolstoneI18n.locale, locale);
      const optCopy = optCtx.SolstoneCopy;
      const words = optCopy.accessCopy('safari');
      const expectedParts = allSitesFailed
        ? [optCopy.safariStopLine(), words.grantedNote].filter(Boolean)
        : [optCopy.everySiteOnLine('safari'), optCopy.safariStopLine(), words.grantedNote].filter(Boolean);
      assert.equal(
        nodes.get('accessBody').textContent,
        expectedParts.join(expectedGap),
        `options accessBody locale=${locale} allSitesFailed=${allSitesFailed}`,
      );
    }
  }
});
