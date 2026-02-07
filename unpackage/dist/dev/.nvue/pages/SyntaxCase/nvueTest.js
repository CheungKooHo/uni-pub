import { _ as _export_sfc, f as formatAppLog } from "../../_plugin-vue_export-helper.js";
import { resolveComponent, openBlock, createElementBlock, createElementVNode, toDisplayString, createVNode, withCtx, createTextVNode } from "vue";
const _sfc_main = {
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
  const _component_button = resolveComponent("button");
  return openBlock(), createElementBlock("scroll-view", {
    scrollY: true,
    showScrollbar: true,
    enableBackToTop: true,
    bubble: "true",
    style: { flexDirection: "column" }
  }, [
    createElementVNode("div", null, [
      createElementVNode(
        "u-text",
        null,
        "宽：" + toDisplayString(_ctx.width) + "，高：" + toDisplayString(_ctx.height),
        1
        /* TEXT */
      ),
      createVNode(_component_button, { onClick: $options.getSystemInfoClick }, {
        default: withCtx(() => [
          createTextVNode("getSystemInfo测试")
        ]),
        _: 1
        /* STABLE */
      }, 8, ["onClick"])
    ])
  ]);
}
const nvueTest = /* @__PURE__ */ _export_sfc(_sfc_main, [["render", _sfc_render], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SyntaxCase/nvueTest.nvue"]]);
export {
  nvueTest as default
};
