import { _ as _export_sfc, f as formatAppLog, r as resolveEasycom } from "../../../_plugin-vue_export-helper.js";
import { resolveComponent, resolveDynamicComponent, openBlock, createElementBlock, createElementVNode, createVNode, withCtx, createTextVNode, normalizeStyle } from "vue";
uni;
const UtsAnimationViewComponent = {};
const _sfc_main = {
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
  const _component_button = resolveComponent("button");
  resolveEasycom(resolveDynamicComponent("uts-animation-view"), UtsAnimationViewComponent);
  return openBlock(), createElementBlock("scroll-view", {
    scrollY: true,
    showScrollbar: true,
    enableBackToTop: true,
    bubble: "true",
    style: { flexDirection: "column" }
  }, [
    createElementVNode("div", null, [
      createVNode(_component_button, { onClick: $options.changeUrl }, {
        default: withCtx(() => [
          createTextVNode("播放本地动画资源")
        ]),
        _: 1
        /* STABLE */
      }, 8, ["onClick"]),
      createVNode(_component_button, { onClick: $options.changeServerUrl }, {
        default: withCtx(() => [
          createTextVNode("播放远程动画资源")
        ]),
        _: 1
        /* STABLE */
      }, 8, ["onClick"]),
      createVNode(_component_button, { onClick: $options.changeAutoPlay }, {
        default: withCtx(() => [
          createTextVNode("测试AutoPlay")
        ]),
        _: 1
        /* STABLE */
      }, 8, ["onClick"]),
      createVNode(_component_button, { onClick: $options.changeLoop }, {
        default: withCtx(() => [
          createTextVNode("测试Loop")
        ]),
        _: 1
        /* STABLE */
      }, 8, ["onClick"]),
      createVNode(_component_button, {
        onClick: _cache[0] || (_cache[0] = ($event) => $options.changeAction(1))
      }, {
        default: withCtx(() => [
          createTextVNode("测试action play")
        ]),
        _: 1
        /* STABLE */
      }),
      createVNode(_component_button, {
        onClick: _cache[1] || (_cache[1] = ($event) => $options.changeAction(2))
      }, {
        default: withCtx(() => [
          createTextVNode("测试action pause")
        ]),
        _: 1
        /* STABLE */
      }),
      createVNode(_component_button, {
        onClick: _cache[2] || (_cache[2] = ($event) => $options.changeAction(3))
      }, {
        default: withCtx(() => [
          createTextVNode("测试action stop")
        ]),
        _: 1
        /* STABLE */
      }),
      createElementVNode("uts-animation-view", {
        ref: "animView",
        path: $data.animUrl,
        autoplay: $data.autoplay,
        loop: $data.loop,
        action: $data.action,
        hidden: $data.hidden,
        onBindended: _cache[3] || (_cache[3] = (...args) => $options.testAnimEnd && $options.testAnimEnd(...args)),
        onClick: _cache[4] || (_cache[4] = (...args) => $options.lottieClickTest && $options.lottieClickTest(...args)),
        onLongpress: _cache[5] || (_cache[5] = (...args) => $options.lottieLongpressTest && $options.lottieLongpressTest(...args)),
        style: normalizeStyle({ width: $data.widthNum + "rpx", height: $data.heightNum + "px", background: $data.yanse })
      }, null, 44, ["path", "autoplay", "loop", "action", "hidden"])
    ])
  ]);
}
const index = /* @__PURE__ */ _export_sfc(_sfc_main, [["render", _sfc_render], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SDKIntegration/Lottie/index.nvue"]]);
export {
  index as default
};
