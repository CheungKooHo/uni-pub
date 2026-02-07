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

  // ../../../../../../Users/klein/Desktop/Klein/ISP/UNI/uni-pub/unpackage/dist/dev/.nvue/_plugin-vue_export-helper.js
  var import_vue = __toESM(require_vue());
  function formatAppLog(type, filename, ...args) {
    if (uni.__log__) {
      uni.__log__(type, filename, ...args);
    } else {
      console[type].apply(console, [...args, filename]);
    }
  }
  var _export_sfc = (sfc, props) => {
    const target = sfc.__vccOpts || sfc;
    for (const [key, val] of props) {
      target[key] = val;
    }
    return target;
  };

  // ../../../../../../Users/klein/Desktop/Klein/ISP/UNI/uni-pub/unpackage/dist/dev/.nvue/pages/SyntaxCase/nvueTest.js
  var import_vue2 = __toESM(require_vue());
  var _sfc_main = {
    data: {
      width: "",
      height: ""
    },
    onLoad() {
      formatAppLog("log", "at pages/SyntaxCase/nvueTest.nvue:15", "onload");
    },
    methods: {
      getSystemInfoClick: function() {
        formatAppLog("log", "at pages/SyntaxCase/nvueTest.nvue:20", "getSystemInfoClick");
        try {
          let systemInfo = uni.getSystemInfoSync();
          this.height = systemInfo.screenHeight;
          this.width = systemInfo.screenWidth;
          formatAppLog("log", "at pages/SyntaxCase/nvueTest.nvue:26", "globalScreenHeight", this.height, "globalScreenWidth", this.width);
        } catch (e) {
          formatAppLog("error", "at pages/SyntaxCase/nvueTest.nvue:29", e);
        }
      }
    }
  };
  function _sfc_render(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_button = (0, import_vue2.resolveComponent)("button");
    return (0, import_vue2.openBlock)(), (0, import_vue2.createElementBlock)("scroll-view", {
      scrollY: true,
      showScrollbar: true,
      enableBackToTop: true,
      bubble: "true",
      style: { flexDirection: "column" }
    }, [
      (0, import_vue2.createElementVNode)("div", null, [
        (0, import_vue2.createElementVNode)(
          "u-text",
          null,
          "\u5BBD\uFF1A" + (0, import_vue2.toDisplayString)(_ctx.width) + "\uFF0C\u9AD8\uFF1A" + (0, import_vue2.toDisplayString)(_ctx.height),
          1
          /* TEXT */
        ),
        (0, import_vue2.createVNode)(_component_button, { onClick: $options.getSystemInfoClick }, {
          default: (0, import_vue2.withCtx)(() => [
            (0, import_vue2.createTextVNode)("getSystemInfo\u6D4B\u8BD5")
          ]),
          _: 1
          /* STABLE */
        }, 8, ["onClick"])
      ])
    ]);
  }
  var nvueTest = /* @__PURE__ */ _export_sfc(_sfc_main, [["render", _sfc_render], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SyntaxCase/nvueTest.nvue"]]);

  // <stdin>
  var webview = plus.webview.currentWebview();
  if (webview) {
    const __pageId = parseInt(webview.id);
    const __pagePath = "pages/SyntaxCase/nvueTest";
    let __pageQuery = {};
    try {
      __pageQuery = JSON.parse(webview.__query__);
    } catch (e) {
    }
    nvueTest.mpType = "page";
    const app = Vue.createPageApp(nvueTest, { $store: getApp({ allowDefault: true }).$store, __pageId, __pagePath, __pageQuery });
    app.provide("__globalStyles", Vue.useCssStyles([...__uniConfig.styles, ...nvueTest.styles || []]));
    app.mount("#root");
  }
})();
