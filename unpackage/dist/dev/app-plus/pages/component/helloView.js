"use weex:vue";

if (typeof Promise !== 'undefined' && !Promise.prototype.finally) {
  Promise.prototype.finally = function(callback) {
    const promise = this.constructor
    return this.then(
      value => promise.resolve(callback()).then(() => value),
      reason => promise.resolve(callback()).then(() => {
        throw reason
      })
    )
  }
};

if (typeof uni !== 'undefined' && uni && uni.requireGlobal) {
  const global = uni.requireGlobal()
  ArrayBuffer = global.ArrayBuffer
  Int8Array = global.Int8Array
  Uint8Array = global.Uint8Array
  Uint8ClampedArray = global.Uint8ClampedArray
  Int16Array = global.Int16Array
  Uint16Array = global.Uint16Array
  Int32Array = global.Int32Array
  Uint32Array = global.Uint32Array
  Float32Array = global.Float32Array
  Float64Array = global.Float64Array
  BigInt64Array = global.BigInt64Array
  BigUint64Array = global.BigUint64Array
};


(() => {
  var __create = Object.create;
  var __defProp = Object.defineProperty;
  var __getOwnPropDesc = Object.getOwnPropertyDescriptor;
  var __getOwnPropNames = Object.getOwnPropertyNames;
  var __getProtoOf = Object.getPrototypeOf;
  var __hasOwnProp = Object.prototype.hasOwnProperty;
  var __commonJS = (cb, mod) => function __require() {
    return mod || (0, cb[__getOwnPropNames(cb)[0]])((mod = { exports: {} }).exports, mod), mod.exports;
  };
  var __copyProps = (to, from, except, desc) => {
    if (from && typeof from === "object" || typeof from === "function") {
      for (let key of __getOwnPropNames(from))
        if (!__hasOwnProp.call(to, key) && key !== except)
          __defProp(to, key, { get: () => from[key], enumerable: !(desc = __getOwnPropDesc(from, key)) || desc.enumerable });
    }
    return to;
  };
  var __toESM = (mod, isNodeMode, target) => (target = mod != null ? __create(__getProtoOf(mod)) : {}, __copyProps(
    // If the importer is in node compatibility mode or this is not an ESM
    // file that has been converted to a CommonJS file using a Babel-
    // compatible transform (i.e. "__esModule" has not been set), then set
    // "default" to the CommonJS "module.exports" for node compatibility.
    isNodeMode || !mod || !mod.__esModule ? __defProp(target, "default", { value: mod, enumerable: true }) : target,
    mod
  ));

  // vue-ns:vue
  var require_vue = __commonJS({
    "vue-ns:vue"(exports, module) {
      module.exports = Vue;
    }
  });

  // ../../../../../../Users/klein/Desktop/Klein/ISP/UNI/uni-pub/unpackage/dist/dev/.nvue/pages/component/helloView.js
  var import_vue2 = __toESM(require_vue());

  // ../../../../../../Users/klein/Desktop/Klein/ISP/UNI/uni-pub/unpackage/dist/dev/.nvue/_plugin-vue_export-helper.js
  var import_vue = __toESM(require_vue());
  function resolveEasycom(component, easycom) {
    return typeof component === "string" ? easycom : component;
  }
  var _export_sfc = (sfc, props) => {
    const target = sfc.__vccOpts || sfc;
    for (const [key, val] of props) {
      target[key] = val;
    }
    return target;
  };

  // ../../../../../../Users/klein/Desktop/Klein/ISP/UNI/uni-pub/unpackage/dist/dev/.nvue/pages/component/helloView.js
  uni;
  var UtsHelloContainerComponent = {};
  var UtsHelloViewComponent = {};
  var _imports_0 = "/static/logo.png";
  var _sfc_main = {};
  function _sfc_render(_ctx, _cache) {
    resolveEasycom((0, import_vue2.resolveDynamicComponent)("uts-hello-view"), UtsHelloViewComponent);
    resolveEasycom((0, import_vue2.resolveDynamicComponent)("uts-hello-container"), UtsHelloContainerComponent);
    return (0, import_vue2.openBlock)(), (0, import_vue2.createElementBlock)("scroll-view", {
      scrollY: true,
      showScrollbar: true,
      enableBackToTop: true,
      bubble: "true",
      style: { flexDirection: "column" }
    }, [
      (0, import_vue2.createElementVNode)("div", null, [
        (0, import_vue2.createElementVNode)("uts-hello-view", {
          buttonText: "\u70B9\u51FB\u6309\u94AE\u5185\u5BB9",
          style: { "width": "375px", "height": "375px", "background-color": "aqua" }
        }),
        (0, import_vue2.createElementVNode)("uts-hello-container", { style: { "flex": "1", "background-color": "red" } }, [
          (0, import_vue2.createElementVNode)("u-text", { style: { "left": "100px", "top": "100px", "background-color": "green" } }, "\u6587\u672C\u7EC4\u4EF6"),
          (0, import_vue2.createElementVNode)("u-image", {
            src: _imports_0,
            mode: "aspectFit"
          })
        ])
      ])
    ]);
  }
  var helloView = /* @__PURE__ */ _export_sfc(_sfc_main, [["render", _sfc_render], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/component/helloView.nvue"]]);

  // <stdin>
  var webview = plus.webview.currentWebview();
  if (webview) {
    const __pageId = parseInt(webview.id);
    const __pagePath = "pages/component/helloView";
    let __pageQuery = {};
    try {
      __pageQuery = JSON.parse(webview.__query__);
    } catch (e) {
    }
    helloView.mpType = "page";
    const app = Vue.createPageApp(helloView, { $store: getApp({ allowDefault: true }).$store, __pageId, __pagePath, __pageQuery });
    app.provide("__globalStyles", Vue.useCssStyles([...__uniConfig.styles, ...helloView.styles || []]));
    app.mount("#root");
  }
})();
