import { resolveDynamicComponent, openBlock, createElementBlock, createElementVNode } from "vue";
import { _ as _export_sfc, r as resolveEasycom } from "../../_plugin-vue_export-helper.js";
uni;
const UtsHelloContainerComponent = {};
const UtsHelloViewComponent = {};
const _imports_0 = "/static/logo.png";
const _sfc_main = {};
function _sfc_render(_ctx, _cache) {
  resolveEasycom(resolveDynamicComponent("uts-hello-view"), UtsHelloViewComponent);
  resolveEasycom(resolveDynamicComponent("uts-hello-container"), UtsHelloContainerComponent);
  return openBlock(), createElementBlock("scroll-view", {
    scrollY: true,
    showScrollbar: true,
    enableBackToTop: true,
    bubble: "true",
    style: { flexDirection: "column" }
  }, [
    createElementVNode("div", null, [
      createElementVNode("uts-hello-view", {
        buttonText: "点击按钮内容",
        style: { "width": "375px", "height": "375px", "background-color": "aqua" }
      }),
      createElementVNode("uts-hello-container", { style: { "flex": "1", "background-color": "red" } }, [
        createElementVNode("u-text", { style: { "left": "100px", "top": "100px", "background-color": "green" } }, "文本组件"),
        createElementVNode("u-image", {
          src: _imports_0,
          mode: "aspectFit"
        })
      ])
    ])
  ]);
}
const helloView = /* @__PURE__ */ _export_sfc(_sfc_main, [["render", _sfc_render], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/component/helloView.nvue"]]);
export {
  helloView as default
};
