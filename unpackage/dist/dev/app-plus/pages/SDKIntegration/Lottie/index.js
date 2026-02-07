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

  // ../../../../../../Users/klein/Desktop/Klein/ISP/UNI/uni-pub/unpackage/dist/dev/.nvue/pages/SDKIntegration/Lottie/index.js
  var import_vue2 = __toESM(require_vue());
  uni;
  var UtsAnimationViewComponent = {};
  var _sfc_main = {
    data() {
      return {
        hidden: false,
        autoplay: false,
        action: "play",
        loop: false,
        yanse: "red",
        widthNum: 750,
        heightNum: 200,
        comShow: true,
        animUrl: "/static/anim_a.json"
      };
    },
    methods: {
      changeAutoPlay: function() {
        this.autoplay = !this.autoplay;
      },
      changeUrl: function() {
        if (this.animUrl == "/static/anim_a.json") {
          this.animUrl = "/static/anim_b.json";
        } else {
          this.animUrl = "/static/anim_a.json";
        }
      },
      changeServerUrl: function() {
        this.animUrl = "https://b.bdstatic.com/miniapp/images/lottie_example_one.json";
      },
      changeAction: function(type) {
        if (type == 1) {
          this.action = "play";
        } else if (type == 2) {
          this.action = "pause";
        } else if (type == 3) {
          this.action = "stop";
        }
      },
      changeLoop: function() {
        this.loop = !this.loop;
      },
      testAnimEnd: function(res) {
        formatAppLog("log", "at pages/SDKIntegration/Lottie/index.nvue:65", "testAnimEnd");
        formatAppLog("log", "at pages/SDKIntegration/Lottie/index.nvue:66", res);
      },
      changeRepeat: function(res) {
        this.$refs["animView"].updateRepeatConfig("RESTART");
      },
      lottieClickTest: function(res) {
        formatAppLog("log", "at pages/SDKIntegration/Lottie/index.nvue:73", "lottieClickTest");
        formatAppLog("log", "at pages/SDKIntegration/Lottie/index.nvue:74", res);
      },
      lottieLongpressTest: function(res) {
        formatAppLog("log", "at pages/SDKIntegration/Lottie/index.nvue:77", "lottieClickTest");
        formatAppLog("log", "at pages/SDKIntegration/Lottie/index.nvue:78", res);
      }
    }
  };
  function _sfc_render(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_button = (0, import_vue2.resolveComponent)("button");
    resolveEasycom((0, import_vue2.resolveDynamicComponent)("uts-animation-view"), UtsAnimationViewComponent);
    return (0, import_vue2.openBlock)(), (0, import_vue2.createElementBlock)("scroll-view", {
      scrollY: true,
      showScrollbar: true,
      enableBackToTop: true,
      bubble: "true",
      style: { flexDirection: "column" }
    }, [
      (0, import_vue2.createElementVNode)("div", null, [
        (0, import_vue2.createVNode)(_component_button, { onClick: $options.changeUrl }, {
          default: (0, import_vue2.withCtx)(() => [
            (0, import_vue2.createTextVNode)("\u64AD\u653E\u672C\u5730\u52A8\u753B\u8D44\u6E90")
          ]),
          _: 1
          /* STABLE */
        }, 8, ["onClick"]),
        (0, import_vue2.createVNode)(_component_button, { onClick: $options.changeServerUrl }, {
          default: (0, import_vue2.withCtx)(() => [
            (0, import_vue2.createTextVNode)("\u64AD\u653E\u8FDC\u7A0B\u52A8\u753B\u8D44\u6E90")
          ]),
          _: 1
          /* STABLE */
        }, 8, ["onClick"]),
        (0, import_vue2.createVNode)(_component_button, { onClick: $options.changeAutoPlay }, {
          default: (0, import_vue2.withCtx)(() => [
            (0, import_vue2.createTextVNode)("\u6D4B\u8BD5AutoPlay")
          ]),
          _: 1
          /* STABLE */
        }, 8, ["onClick"]),
        (0, import_vue2.createVNode)(_component_button, { onClick: $options.changeLoop }, {
          default: (0, import_vue2.withCtx)(() => [
            (0, import_vue2.createTextVNode)("\u6D4B\u8BD5Loop")
          ]),
          _: 1
          /* STABLE */
        }, 8, ["onClick"]),
        (0, import_vue2.createVNode)(_component_button, {
          onClick: _cache[0] || (_cache[0] = ($event) => $options.changeAction(1))
        }, {
          default: (0, import_vue2.withCtx)(() => [
            (0, import_vue2.createTextVNode)("\u6D4B\u8BD5action play")
          ]),
          _: 1
          /* STABLE */
        }),
        (0, import_vue2.createVNode)(_component_button, {
          onClick: _cache[1] || (_cache[1] = ($event) => $options.changeAction(2))
        }, {
          default: (0, import_vue2.withCtx)(() => [
            (0, import_vue2.createTextVNode)("\u6D4B\u8BD5action pause")
          ]),
          _: 1
          /* STABLE */
        }),
        (0, import_vue2.createVNode)(_component_button, {
          onClick: _cache[2] || (_cache[2] = ($event) => $options.changeAction(3))
        }, {
          default: (0, import_vue2.withCtx)(() => [
            (0, import_vue2.createTextVNode)("\u6D4B\u8BD5action stop")
          ]),
          _: 1
          /* STABLE */
        }),
        (0, import_vue2.createElementVNode)("uts-animation-view", {
          ref: "animView",
          path: $data.animUrl,
          autoplay: $data.autoplay,
          loop: $data.loop,
          action: $data.action,
          hidden: $data.hidden,
          onBindended: _cache[3] || (_cache[3] = (...args) => $options.testAnimEnd && $options.testAnimEnd(...args)),
          onClick: _cache[4] || (_cache[4] = (...args) => $options.lottieClickTest && $options.lottieClickTest(...args)),
          onLongpress: _cache[5] || (_cache[5] = (...args) => $options.lottieLongpressTest && $options.lottieLongpressTest(...args)),
          style: (0, import_vue2.normalizeStyle)({ width: $data.widthNum + "rpx", height: $data.heightNum + "px", background: $data.yanse })
        }, null, 44, ["path", "autoplay", "loop", "action", "hidden"])
      ])
    ]);
  }
  var index = /* @__PURE__ */ _export_sfc(_sfc_main, [["render", _sfc_render], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SDKIntegration/Lottie/index.nvue"]]);

  // <stdin>
  var webview = plus.webview.currentWebview();
  if (webview) {
    const __pageId = parseInt(webview.id);
    const __pagePath = "pages/SDKIntegration/Lottie/index";
    let __pageQuery = {};
    try {
      __pageQuery = JSON.parse(webview.__query__);
    } catch (e) {
    }
    index.mpType = "page";
    const app = Vue.createPageApp(index, { $store: getApp({ allowDefault: true }).$store, __pageId, __pagePath, __pageQuery });
    app.provide("__globalStyles", Vue.useCssStyles([...__uniConfig.styles, ...index.styles || []]));
    app.mount("#root");
  }
})();
