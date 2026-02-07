if (typeof Promise !== "undefined" && !Promise.prototype.finally) {
  Promise.prototype.finally = function(callback) {
    const promise = this.constructor;
    return this.then(
      (value) => promise.resolve(callback()).then(() => value),
      (reason) => promise.resolve(callback()).then(() => {
        throw reason;
      })
    );
  };
}
;
if (typeof uni !== "undefined" && uni && uni.requireGlobal) {
  const global = uni.requireGlobal();
  ArrayBuffer = global.ArrayBuffer;
  Int8Array = global.Int8Array;
  Uint8Array = global.Uint8Array;
  Uint8ClampedArray = global.Uint8ClampedArray;
  Int16Array = global.Int16Array;
  Uint16Array = global.Uint16Array;
  Int32Array = global.Int32Array;
  Uint32Array = global.Uint32Array;
  Float32Array = global.Float32Array;
  Float64Array = global.Float64Array;
  BigInt64Array = global.BigInt64Array;
  BigUint64Array = global.BigUint64Array;
}
;
if (uni.restoreGlobal) {
  uni.restoreGlobal(Vue, weex, plus, setTimeout, clearTimeout, setInterval, clearInterval);
}
(function(vue) {
  "use strict";
  const _export_sfc = (sfc, props) => {
    const target = sfc.__vccOpts || sfc;
    for (const [key, val] of props) {
      target[key] = val;
    }
    return target;
  };
  const _sfc_main$k = {
    name: "page-head",
    props: {
      title: {
        type: String,
        default: ""
      }
    }
  };
  function _sfc_render$j(_ctx, _cache, $props, $setup, $data, $options) {
    return vue.openBlock(), vue.createElementBlock("view", { class: "common-page-head" }, [
      vue.createElementVNode("view", { class: "common-page-head-title-box" }, [
        vue.createElementVNode(
          "text",
          { class: "common-page-head-title" },
          vue.toDisplayString($props.title),
          1
          /* TEXT */
        )
      ])
    ]);
  }
  const __easycom_0 = /* @__PURE__ */ _export_sfc(_sfc_main$k, [["render", _sfc_render$j], ["__scopeId", "data-v-e80b2f0b"], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/components/page-head/page-head.vue"]]);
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
  const { registerUTSInterface: registerUTSInterface$b, initUTSProxyClass: initUTSProxyClass$b, initUTSProxyFunction: initUTSProxyFunction$b, initUTSPackageName: initUTSPackageName$b, initUTSIndexClassName: initUTSIndexClassName$b, initUTSClassName: initUTSClassName$b } = uni;
  const name$b = "utsHelloworld";
  const moduleName$b = "uts-helloworld";
  const moduleType$b = "";
  const errMsg$b = ``;
  const is_uni_modules$b = true;
  const pkg$b = /* @__PURE__ */ initUTSPackageName$b(name$b, is_uni_modules$b);
  const cls$b = /* @__PURE__ */ initUTSIndexClassName$b(name$b, is_uni_modules$b);
  const callWithoutParam = /* @__PURE__ */ initUTSProxyFunction$b(false, { moduleName: moduleName$b, moduleType: moduleType$b, errMsg: errMsg$b, main: true, package: pkg$b, class: cls$b, name: "callWithoutParamByJs", keepAlive: false, params: [{ "name": "success", "type": "UTSCallback" }], return: "" });
  const callWithStringParam = /* @__PURE__ */ initUTSProxyFunction$b(false, { moduleName: moduleName$b, moduleType: moduleType$b, errMsg: errMsg$b, main: true, package: pkg$b, class: cls$b, name: "callWithStringParamByJs", keepAlive: false, params: [{ "name": "input", "type": "string" }, { "name": "success", "type": "UTSCallback" }], return: "" });
  const callWithJSONParam = /* @__PURE__ */ initUTSProxyFunction$b(false, { moduleName: moduleName$b, moduleType: moduleType$b, errMsg: errMsg$b, main: true, package: pkg$b, class: cls$b, name: "callWithJSONParamByJs", keepAlive: false, params: [{ "name": "opts", "type": "UTSSDKModulesUtsHelloworldJsonParamOptionsJSONObject" }], return: "" });
  const onCallback = /* @__PURE__ */ initUTSProxyFunction$b(false, { moduleName: moduleName$b, moduleType: moduleType$b, errMsg: errMsg$b, main: true, package: pkg$b, class: cls$b, name: "onCallbackByJs", keepAlive: false, params: [{ "name": "callback", "type": "UTSCallback" }], return: "" });
  const { registerUTSInterface: registerUTSInterface$a, initUTSProxyClass: initUTSProxyClass$a, initUTSProxyFunction: initUTSProxyFunction$a, initUTSPackageName: initUTSPackageName$a, initUTSIndexClassName: initUTSIndexClassName$a, initUTSClassName: initUTSClassName$a } = uni;
  const name$a = "utsTestB";
  const moduleName$a = "uts-test-b";
  const moduleType$a = "";
  const errMsg$a = ``;
  const is_uni_modules$a = true;
  const pkg$a = /* @__PURE__ */ initUTSPackageName$a(name$a, is_uni_modules$a);
  const cls$a = /* @__PURE__ */ initUTSIndexClassName$a(name$a, is_uni_modules$a);
  const testb = /* @__PURE__ */ initUTSProxyFunction$a(false, { moduleName: moduleName$a, moduleType: moduleType$a, errMsg: errMsg$a, main: true, package: pkg$a, class: cls$a, name: "testbByJs", keepAlive: false, params: [], return: "" });
  const _sfc_main$j = {
    data() {
      return {
        title: "UTS入门示例",
        stringParam: "hello world"
      };
    },
    methods: {
      /**
       * 测试无参数调用
       */
      testDoSthWithCallback: function() {
        callWithoutParam(
          () => {
            uni.showToast({
              title: "成功调用uts插件uts-helloworld的callWithoutParam",
              icon: "none"
            });
          }
        );
      },
      /**
       * 测试字符串参数回调
       */
      testDoSthWithString: function() {
        callWithStringParam(
          this.stringParam,
          function(response) {
            uni.showToast({
              title: "uts插件uts-helloworld的onCallback方法：" + response,
              icon: "none"
            });
          }
        );
      },
      /**
       * 测试json参数回调
       */
      testDoSthWithJSON: function() {
        var inputObject = {
          inputText: this.stringParam,
          errCode: 0,
          complete: (res) => {
            uni.showToast({
              title: "嵌套回调结果:" + JSON.stringify(res),
              icon: "none"
            });
          }
        };
        callWithJSONParam({
          input: inputObject,
          success: function(response) {
            uni.showToast({
              title: "执行结果:" + JSON.stringify(response),
              icon: "none"
            });
          }
        });
      },
      testCallback: function() {
        onCallback(
          function(response) {
            uni.showToast({
              title: "uts插件uts-helloworld的callWithStringParam方法收到了你输入的字符串：" + response,
              icon: "none"
            });
          }
        );
      },
      /**
       * 测试内置对象
       */
      testBuildinObject: function() {
        uni.navigateTo({
          url: `/pages/index/basicTest`
        });
      },
      /**
       * 测试插件依赖
       */
      testPluginDepend() {
        testb();
      }
    }
  };
  function _sfc_render$i(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createVNode(_component_page_head, { title: $data.title }, null, 8, ["title"]),
      vue.withDirectives(vue.createElementVNode(
        "input",
        {
          class: "uni-input",
          "onUpdate:modelValue": _cache[0] || (_cache[0] = ($event) => $data.stringParam = $event)
        },
        null,
        512
        /* NEED_PATCH */
      ), [
        [vue.vModelText, $data.stringParam]
      ]),
      vue.createElementVNode("view", { class: "uni-btn-v uni-common-mt" }, [
        vue.createElementVNode("button", {
          type: "primary",
          onClick: _cache[1] || (_cache[1] = (...args) => $options.testDoSthWithCallback && $options.testDoSthWithCallback(...args))
        }, "uts异步方法（无参数）"),
        vue.createElementVNode("button", {
          type: "primary",
          onClick: _cache[2] || (_cache[2] = (...args) => $options.testDoSthWithString && $options.testDoSthWithString(...args))
        }, "uts异步方法（字符串参数）"),
        vue.createElementVNode("button", {
          type: "primary",
          onClick: _cache[3] || (_cache[3] = (...args) => $options.testDoSthWithJSON && $options.testDoSthWithJSON(...args))
        }, "uts异步方法（json参数）"),
        vue.createElementVNode("button", {
          type: "primary",
          onClick: _cache[4] || (_cache[4] = (...args) => $options.testCallback && $options.testCallback(...args))
        }, "多次回调示例"),
        vue.createElementVNode("button", {
          type: "primary",
          onClick: _cache[5] || (_cache[5] = (...args) => $options.testPluginDepend && $options.testPluginDepend(...args))
        }, "uts插件依赖示例"),
        vue.createElementVNode("button", {
          type: "primary",
          onClick: _cache[6] || (_cache[6] = (...args) => $options.testBuildinObject && $options.testBuildinObject(...args))
        }, "内置对象语法测试")
      ])
    ]);
  }
  const PagesIndexIndex = /* @__PURE__ */ _export_sfc(_sfc_main$j, [["render", _sfc_render$i], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/index/index.vue"]]);
  const { registerUTSInterface: registerUTSInterface$9, initUTSProxyClass: initUTSProxyClass$9, initUTSProxyFunction: initUTSProxyFunction$9, initUTSPackageName: initUTSPackageName$9, initUTSIndexClassName: initUTSIndexClassName$9, initUTSClassName: initUTSClassName$9 } = uni;
  const name$9 = "utsTests";
  const moduleName$9 = "uts-tests";
  const moduleType$9 = "";
  const errMsg$9 = ``;
  const is_uni_modules$9 = true;
  const pkg$9 = /* @__PURE__ */ initUTSPackageName$9(name$9, is_uni_modules$9);
  const cls$9 = /* @__PURE__ */ initUTSIndexClassName$9(name$9, is_uni_modules$9);
  const runTests = /* @__PURE__ */ initUTSProxyFunction$9(false, { moduleName: moduleName$9, moduleType: moduleType$9, errMsg: errMsg$9, main: true, package: pkg$9, class: cls$9, name: "runTestsByJs", keepAlive: false, params: [], return: "" });
  const { registerUTSInterface: registerUTSInterface$8, initUTSProxyClass: initUTSProxyClass$8, initUTSProxyFunction: initUTSProxyFunction$8, initUTSPackageName: initUTSPackageName$8, initUTSIndexClassName: initUTSIndexClassName$8, initUTSClassName: initUTSClassName$8 } = uni;
  const name$8 = "utsTestSyntaxUnion";
  const moduleName$8 = "uts-test-syntax-union";
  const moduleType$8 = "";
  const errMsg$8 = ``;
  const is_uni_modules$8 = true;
  const pkg$8 = /* @__PURE__ */ initUTSPackageName$8(name$8, is_uni_modules$8);
  const cls$8 = /* @__PURE__ */ initUTSIndexClassName$8(name$8, is_uni_modules$8);
  const testSyntaxUnion = /* @__PURE__ */ initUTSProxyFunction$8(false, { moduleName: moduleName$8, moduleType: moduleType$8, errMsg: errMsg$8, main: true, package: pkg$8, class: cls$8, name: "testSyntaxUnionByJs", keepAlive: false, params: [], return: "" });
  const _sfc_main$i = {
    data() {
      return {
        title: "UTS基础语法",
        result: {}
      };
    },
    onReady() {
      testSyntaxUnion();
      this.test();
    },
    methods: {
      test() {
        this.result = runTests();
        formatAppLog("log", "at pages/index/basicTest.vue:38", this.result);
      }
    }
  };
  function _sfc_render$h(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", { class: "content" }, [
      vue.createVNode(_component_page_head, { title: $data.title }, null, 8, ["title"]),
      (vue.openBlock(true), vue.createElementBlock(
        vue.Fragment,
        null,
        vue.renderList($data.result, (item, name2) => {
          return vue.openBlock(), vue.createElementBlock("view", {
            key: name2,
            class: "result"
          }, [
            vue.createElementVNode(
              "view",
              null,
              vue.toDisplayString(name2) + "测试结果：",
              1
              /* TEXT */
            ),
            vue.createElementVNode(
              "view",
              null,
              " 测试api：" + vue.toDisplayString(item.passed.join(", ")),
              1
              /* TEXT */
            ),
            vue.createElementVNode(
              "view",
              null,
              "总共：" + vue.toDisplayString(item.total),
              1
              /* TEXT */
            ),
            vue.createElementVNode(
              "view",
              null,
              "通过：" + vue.toDisplayString(item.passed.length),
              1
              /* TEXT */
            ),
            vue.createElementVNode(
              "view",
              null,
              "失败：" + vue.toDisplayString(item.failed.length),
              1
              /* TEXT */
            ),
            (vue.openBlock(true), vue.createElementBlock(
              vue.Fragment,
              null,
              vue.renderList(item.failed, (fail, index) => {
                return vue.openBlock(), vue.createElementBlock("view", {
                  key: index,
                  class: "failed"
                }, [
                  vue.createElementVNode(
                    "view",
                    null,
                    vue.toDisplayString(fail.split("\n")[0]),
                    1
                    /* TEXT */
                  ),
                  vue.createElementVNode(
                    "view",
                    null,
                    vue.toDisplayString(fail.split("\n")[1]),
                    1
                    /* TEXT */
                  )
                ]);
              }),
              128
              /* KEYED_FRAGMENT */
            ))
          ]);
        }),
        128
        /* KEYED_FRAGMENT */
      ))
    ]);
  }
  const PagesIndexBasicTest = /* @__PURE__ */ _export_sfc(_sfc_main$i, [["render", _sfc_render$h], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/index/basicTest.vue"]]);
  const { registerUTSInterface: registerUTSInterface$7, initUTSProxyClass: initUTSProxyClass$7, initUTSProxyFunction: initUTSProxyFunction$7, initUTSPackageName: initUTSPackageName$7, initUTSIndexClassName: initUTSIndexClassName$7, initUTSClassName: initUTSClassName$7 } = uni;
  const name$7 = "utsAdvance";
  const moduleName$7 = "uts-advance";
  const moduleType$7 = "";
  const errMsg$7 = ``;
  const is_uni_modules$7 = true;
  const pkg$7 = /* @__PURE__ */ initUTSPackageName$7(name$7, is_uni_modules$7);
  const cls$7 = /* @__PURE__ */ initUTSIndexClassName$7(name$7, is_uni_modules$7);
  const addViewToDecorView = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "addViewToDecorViewByJs", keepAlive: false, params: [], return: "" });
  const removeViewToDecorView = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "removeViewToDecorViewByJs", keepAlive: false, params: [], return: "" });
  const initAppLifecycle = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "initAppLifecycleByJs", keepAlive: false, params: [], return: "" });
  const getLogoPath = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "getLogoPathByJs", keepAlive: false, params: [], return: "" });
  const playAssetAudio = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "playAssetAudioByJs", keepAlive: false, params: [], return: "" });
  const doTimerTask = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "doTimerTaskByJs", keepAlive: false, params: [{ "name": "opts", "type": "UTSSDKModulesUtsAdvanceTimerOptionsJSONObject" }], return: "" });
  const doIntervalTask = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "doIntervalTaskByJs", keepAlive: false, params: [{ "name": "opts", "type": "UTSSDKModulesUtsAdvanceTimerOptionsJSONObject" }], return: "" });
  const clearIntervalTask = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "clearIntervalTaskByJs", keepAlive: false, params: [{ "name": "taskId", "type": "number" }], return: "" });
  const getResourcePath = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "getResourcePathByJs", keepAlive: false, params: [{ "name": "path", "type": "string" }], return: "" });
  const removeExampleImageView = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "removeExampleImageViewByJs", keepAlive: false, params: [], return: "" });
  const inputArray = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "inputArrayByJs", keepAlive: false, params: [{ "name": "input", "type": "string" }], return: "" });
  const inputParam = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "inputParamByJs", keepAlive: false, params: [{ "name": "option", "type": "UTSSDKModulesUtsAdvanceParamOptionsJSONObject" }], return: "" });
  const returnArray = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "returnArrayByJs", keepAlive: false, params: [], return: "" });
  const returnParam = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "returnParamByJs", keepAlive: false, params: [], return: "" });
  const callbackArray = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "callbackArrayByJs", keepAlive: false, params: [{ "name": "callback", "type": "UTSCallback" }], return: "" });
  const callbackParam = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "callbackParamByJs", keepAlive: false, params: [{ "name": "callback", "type": "UTSCallback" }], return: "" });
  const User = /* @__PURE__ */ initUTSProxyClass$7(Object.assign({ moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, package: pkg$7, class: initUTSClassName$7(name$7, "UserByJs", is_uni_modules$7) }, { "constructor": { "params": [{ "name": "hostP", "type": "string" }, { "name": "port", "type": "Int" }] }, "methods": { "describeSelfByJs": { "async": false, "keepAlive": false, "params": [] } }, "staticMethods": {}, "props": ["name", "age"], "staticProps": [], "setters": { "name": { "name": "name", "type": "string" }, "age": { "name": "age", "type": "Int" } }, "staticSetters": {} }));
  const getMetaConfig = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "getMetaConfigByJs", keepAlive: false, params: [], return: "" });
  const stopAssetAudio = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "stopAssetAudioByJs", keepAlive: false, params: [], return: "" });
  const goOtherActivity = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "goOtherActivityByJs", keepAlive: false, params: [{ "name": "imageDone", "type": "UTSCallback" }], return: "" });
  const unRegLifecycle = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "unRegLifecycleByJs", keepAlive: false, params: [], return: "" });
  const quitApp = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "quitAppByJs", keepAlive: false, params: [], return: "" });
  const arrayConvert = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "arrayConvertByJs", keepAlive: false, params: [], return: "" });
  const openFileWithProvider = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "openFileWithProviderByJs", keepAlive: false, params: [], return: "" });
  const DefaultParamTest = /* @__PURE__ */ initUTSProxyClass$7(Object.assign({ moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, package: pkg$7, class: initUTSClassName$7(name$7, "DefaultParamTestByJs", is_uni_modules$7) }, { "constructor": { "params": [] }, "methods": { "execute2ByJs": { "async": false, "keepAlive": false, "params": [{ "name": "msg", "type": "String", "default": "456" }] } }, "staticMethods": { "executeByJs": { "async": false, "keepAlive": false, "params": [{ "name": "msg", "type": "String", "default": "123" }] } }, "props": [], "staticProps": [], "setters": {}, "staticSetters": {} }));
  const defaultParamFunc = /* @__PURE__ */ initUTSProxyFunction$7(false, { moduleName: moduleName$7, moduleType: moduleType$7, errMsg: errMsg$7, main: true, package: pkg$7, class: cls$7, name: "defaultParamFuncByJs", keepAlive: false, params: [{ "name": "msg", "type": "string", "default": "789" }], return: "" });
  const _sfc_main$h = {
    data() {
      return {
        title: "UTS进阶示例",
        taskId: 0,
        list: [
          {
            name: "延迟任务",
            open: false,
            pages: [{
              name: "开启延迟任务",
              function: "testTimer"
            }]
          },
          {
            name: "定时任务",
            open: false,
            pages: [{
              name: "开启定时任务",
              function: "testInterval"
            }, {
              name: "关闭定时任务",
              function: "testClearInterval"
            }]
          },
          {
            name: "资源加载示例",
            open: false,
            pages: [{
              name: "图片加载示例",
              url: "resource/resource"
            }]
          },
          {
            name: "组件开发示例",
            open: false,
            pages: [{
              name: "Hello UTS Component",
              url: "component/helloView"
            }]
          },
          {
            name: "android平台示例",
            open: false,
            pages: [
              {
                name: "activity生命周期监听",
                url: "lifecycle/lifecycle"
              },
              {
                name: "播放asset音频(需自定义基座)",
                url: "advance/android/assetaudio"
              },
              {
                name: "使用三方应用打开项目文件",
                function: "testOpenFileWithProvider"
              },
              {
                name: "操作DecorView",
                url: "advance/android/decorview"
              },
              {
                name: "读取meta配置",
                function: "testMetaRead"
              },
              {
                name: "退出当前应用",
                function: "testQuitApp"
              },
              {
                name: "数组转换测试",
                function: "testArrayConvert"
              }
            ]
          },
          {
            name: "iOS平台示例",
            open: false,
            pages: [{
              name: "资源路径获取示例",
              url: "advance/iOS/getResourcePath"
            }]
          },
          {
            name: "语法示例",
            open: false,
            pages: [
              {
                name: "进阶语法示例",
                url: "SyntaxCase/index"
              },
              {
                name: "参数传递示例",
                url: "SyntaxCase/paramTest"
              },
              {
                name: "实例测试示例",
                url: "SyntaxCase/instanceTest"
              },
              {
                name: "混编测试示例",
                url: "SyntaxCase/MixNativeCode"
              },
              {
                name: "nvue语法示例",
                url: "SyntaxCase/nvueTest"
              }
            ]
          },
          {
            name: "日志打印",
            open: false,
            pages: [{
              name: "console示例",
              url: "SyntaxCase/consoleTest"
            }]
          },
          {
            name: "平台代码示例",
            open: false,
            pages: [{
              name: "UTSAndroid",
              url: "SyntaxCase/utsAndroid"
            }, {
              name: "UTSiOS",
              url: "SyntaxCase/utsiOS"
            }]
          }
        ],
        arrowUpIcon: "/static/icons/arrow-up.png",
        arrowDownIcon: "/static/icons/arrow-down.png",
        arrowRightIcon: "/static/icons/arrow-right.png"
      };
    },
    methods: {
      triggerCollapse(index) {
        for (var i = 0; i < this.list.length; ++i) {
          if (index == i) {
            this.list[i].open = !this.list[i].open;
          } else {
            this.list[i].open = false;
          }
        }
      },
      goDetailPage(e) {
        if (e.function) {
          this[e.function]();
          return;
        }
        uni.navigateTo({
          url: `/pages/${e.url}`
        });
      },
      /**
       * 测试延迟任务
       */
      testTimer: function() {
        doTimerTask({
          start: function(response) {
            uni.showToast({
              title: response,
              icon: "none"
            });
          },
          work: function(response) {
            uni.showToast({
              title: response,
              icon: "none"
            });
          }
        });
      },
      /**
       * 测试周期任务
       */
      testInterval: function() {
        var ret = doIntervalTask({
          start: function(response) {
            uni.showToast({
              title: response,
              icon: "none"
            });
          },
          work: function(response) {
            uni.showToast({
              title: response,
              icon: "none"
            });
          }
        });
        this.taskId = ret.taskId;
      },
      /**
       * 取消周期任务
       */
      testClearInterval: function() {
        formatAppLog("log", "at pages/advance/advance.vue:228", this.taskId);
        clearIntervalTask(this.taskId);
      },
      testInputDialog() {
        getUserInput(function(res) {
          formatAppLog("log", "at pages/advance/advance.vue:233", res);
        });
      },
      testQuitApp() {
        quitApp();
      },
      testOpenFileWithProvider() {
        openFileWithProvider();
      },
      testArrayConvert() {
        let convertRet = arrayConvert();
        if (convertRet) {
          uni.showToast({
            icon: "none",
            title: "数组转换成功"
          });
        }
      },
      testMetaRead() {
        let ret = getMetaConfig();
        uni.showToast({
          icon: "none",
          title: "读取成功,注意查看控制台输出"
        });
        formatAppLog("log", "at pages/advance/advance.vue:257", ret);
      }
    }
  };
  function _sfc_render$g(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", { class: "uni-container" }, [
      vue.createVNode(_component_page_head, { title: $data.title }, null, 8, ["title"]),
      (vue.openBlock(true), vue.createElementBlock(
        vue.Fragment,
        null,
        vue.renderList($data.list, (item, index) => {
          return vue.openBlock(), vue.createElementBlock("view", {
            class: "uni-panel",
            key: index
          }, [
            vue.createElementVNode("view", {
              class: vue.normalizeClass(["uni-panel-h", item.open ? "uni-panel-h-on" : ""]),
              onClick: ($event) => $options.triggerCollapse(index, item)
            }, [
              vue.createElementVNode(
                "text",
                { class: "uni-panel-text" },
                vue.toDisplayString(item.name),
                1
                /* TEXT */
              ),
              vue.createElementVNode("image", {
                src: item.pages.length > 0 ? item.open ? $data.arrowUpIcon : $data.arrowDownIcon : $data.arrowRightIcon,
                class: "uni-icon"
              }, null, 8, ["src"])
            ], 10, ["onClick"]),
            item.open ? (vue.openBlock(), vue.createElementBlock("view", {
              key: 0,
              class: "uni-panel-c"
            }, [
              (vue.openBlock(true), vue.createElementBlock(
                vue.Fragment,
                null,
                vue.renderList(item.pages, (page, key) => {
                  return vue.openBlock(), vue.createElementBlock("view", {
                    class: "uni-navigate-item",
                    key,
                    onClick: ($event) => $options.goDetailPage(page),
                    "hover-class": "uni-navigate-item-active"
                  }, [
                    vue.createElementVNode(
                      "text",
                      { class: "uni-navigate-text" },
                      vue.toDisplayString(page.name),
                      1
                      /* TEXT */
                    ),
                    page.url ? (vue.openBlock(), vue.createElementBlock("image", {
                      key: 0,
                      src: $data.arrowRightIcon,
                      class: "uni-icon"
                    }, null, 8, ["src"])) : vue.createCommentVNode("v-if", true)
                  ], 8, ["onClick"]);
                }),
                128
                /* KEYED_FRAGMENT */
              ))
            ])) : vue.createCommentVNode("v-if", true)
          ]);
        }),
        128
        /* KEYED_FRAGMENT */
      ))
    ]);
  }
  const PagesAdvanceAdvance = /* @__PURE__ */ _export_sfc(_sfc_main$h, [["render", _sfc_render$g], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/advance/advance.vue"]]);
  const { registerUTSInterface: registerUTSInterface$6, initUTSProxyClass: initUTSProxyClass$6, initUTSProxyFunction: initUTSProxyFunction$6, initUTSPackageName: initUTSPackageName$6, initUTSIndexClassName: initUTSIndexClassName$6, initUTSClassName: initUTSClassName$6 } = uni;
  const name$6 = "utsGetbatteryinfo";
  const moduleName$6 = "uts-getbatteryinfo";
  const moduleType$6 = "";
  const errMsg$6 = ``;
  const is_uni_modules$6 = true;
  const pkg$6 = /* @__PURE__ */ initUTSPackageName$6(name$6, is_uni_modules$6);
  const cls$6 = /* @__PURE__ */ initUTSIndexClassName$6(name$6, is_uni_modules$6);
  const getBatteryInfo = /* @__PURE__ */ initUTSProxyFunction$6(false, { moduleName: moduleName$6, moduleType: moduleType$6, errMsg: errMsg$6, main: true, package: pkg$6, class: cls$6, name: "getBatteryInfoByJs", keepAlive: false, params: [{ "name": "options", "type": "UTSSDKModulesUtsGetbatteryinfoGetBatteryInfoOptionsJSONObject" }], return: "" });
  const _sfc_main$g = {
    data() {
      return {
        title: "系统API示例",
        list: [
          {
            name: "设备相关",
            open: false,
            pages: [{
              name: "获取电池电量",
              function: "testGetBatteryCapacity"
            }]
          },
          {
            name: "系统事件",
            open: false,
            pages: [{
              name: "监听系统截屏",
              url: "SystemAPI/ScreenListen/screenlisten"
            }]
          },
          {
            name: "Alert系统弹窗",
            open: false,
            pages: [{
              name: "Alert弹窗",
              url: "SystemAPI/Alert/alert"
            }]
          },
          {
            name: "android平台",
            open: false,
            pages: [{
              name: "自定义activity(需自定义基座)",
              function: "testGotoDemoActivity"
            }]
          }
        ],
        arrowUpIcon: "/static/icons/arrow-up.png",
        arrowDownIcon: "/static/icons/arrow-down.png",
        arrowRightIcon: "/static/icons/arrow-right.png"
      };
    },
    methods: {
      triggerCollapse(index) {
        for (var i = 0; i < this.list.length; ++i) {
          if (index == i) {
            this.list[i].open = !this.list[i].open;
          } else {
            this.list[i].open = false;
          }
        }
      },
      goDetailPage(e) {
        if (e.function) {
          this[e.function]();
          return;
        }
        uni.navigateTo({
          url: `/pages/${e.url}`
        });
      },
      testGetBatteryCapacity() {
        getBatteryInfo({
          success(res) {
            formatAppLog("log", "at pages/SystemAPI/SystemAPI.vue:92", res);
            uni.showToast({
              title: "当前电量：" + res.level + "%",
              icon: "none"
            });
          }
        });
      },
      testGotoDemoActivity() {
        let ret = gotoDemoActivity();
        if (!ret) {
          uni.showToast({
            icon: "none",
            title: "需要在自定义基座中运行"
          });
        }
      }
    }
  };
  function _sfc_render$f(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", { class: "uni-container" }, [
      vue.createVNode(_component_page_head, { title: $data.title }, null, 8, ["title"]),
      (vue.openBlock(true), vue.createElementBlock(
        vue.Fragment,
        null,
        vue.renderList($data.list, (item, index) => {
          return vue.openBlock(), vue.createElementBlock("view", {
            class: "uni-panel",
            key: index
          }, [
            vue.createElementVNode("view", {
              class: vue.normalizeClass(["uni-panel-h", item.open ? "uni-panel-h-on" : ""]),
              onClick: ($event) => $options.triggerCollapse(index, item)
            }, [
              vue.createElementVNode(
                "text",
                { class: "uni-panel-text" },
                vue.toDisplayString(item.name),
                1
                /* TEXT */
              ),
              vue.createElementVNode("image", {
                src: item.pages.length > 0 ? item.open ? $data.arrowUpIcon : $data.arrowDownIcon : $data.arrowRightIcon,
                class: "uni-icon"
              }, null, 8, ["src"])
            ], 10, ["onClick"]),
            item.open ? (vue.openBlock(), vue.createElementBlock("view", {
              key: 0,
              class: "uni-panel-c"
            }, [
              (vue.openBlock(true), vue.createElementBlock(
                vue.Fragment,
                null,
                vue.renderList(item.pages, (page, key) => {
                  return vue.openBlock(), vue.createElementBlock("view", {
                    class: "uni-navigate-item",
                    key,
                    onClick: ($event) => $options.goDetailPage(page),
                    "hover-class": "uni-navigate-item-active"
                  }, [
                    vue.createElementVNode(
                      "text",
                      { class: "uni-navigate-text" },
                      vue.toDisplayString(page.name),
                      1
                      /* TEXT */
                    ),
                    page.url ? (vue.openBlock(), vue.createElementBlock("image", {
                      key: 0,
                      src: $data.arrowRightIcon,
                      class: "uni-icon"
                    }, null, 8, ["src"])) : vue.createCommentVNode("v-if", true)
                  ], 8, ["onClick"]);
                }),
                128
                /* KEYED_FRAGMENT */
              ))
            ])) : vue.createCommentVNode("v-if", true)
          ]);
        }),
        128
        /* KEYED_FRAGMENT */
      ))
    ]);
  }
  const PagesSystemAPISystemAPI = /* @__PURE__ */ _export_sfc(_sfc_main$g, [["render", _sfc_render$f], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SystemAPI/SystemAPI.vue"]]);
  const _sfc_main$f = {
    data() {
      return {
        title: "Alert 示例"
      };
    },
    methods: {
      testShowAlert() {
        showAlert("提示框", "这是一个提示框", (index) => {
          var title = null;
          if (index == 0) {
            title = "点击了确认";
          } else {
            title = "点击了取消";
          }
          uni.showToast({
            title,
            icon: "none"
          });
        });
      },
      testShowPrompt() {
        showPrompt("输入框", "这是一个输入框", "请输入内容", (content) => {
          let title = content.length > 0 ? content : "没有输入内容";
          uni.showToast({
            title,
            icon: "none"
          });
        });
      }
    }
  };
  function _sfc_render$e(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createVNode(_component_page_head, { title: $data.title }, null, 8, ["title"]),
      vue.createElementVNode("view", { class: "uni-padding-wrap uni-common-mt" }, [
        vue.createElementVNode("button", {
          onClick: _cache[0] || (_cache[0] = (...args) => $options.testShowAlert && $options.testShowAlert(...args))
        }, "确认框"),
        vue.createElementVNode("button", {
          onClick: _cache[1] || (_cache[1] = (...args) => $options.testShowPrompt && $options.testShowPrompt(...args))
        }, "输入框")
      ])
    ]);
  }
  const PagesSystemAPIAlertAlert = /* @__PURE__ */ _export_sfc(_sfc_main$f, [["render", _sfc_render$e], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SystemAPI/Alert/alert.vue"]]);
  const { registerUTSInterface: registerUTSInterface$5, initUTSProxyClass: initUTSProxyClass$5, initUTSProxyFunction: initUTSProxyFunction$5, initUTSPackageName: initUTSPackageName$5, initUTSIndexClassName: initUTSIndexClassName$5, initUTSClassName: initUTSClassName$5 } = uni;
  const name$5 = "utsTencentgeolocation";
  const moduleName$5 = "uts-tencentgeolocation";
  const moduleType$5 = "";
  const errMsg$5 = ``;
  const is_uni_modules$5 = true;
  const pkg$5 = /* @__PURE__ */ initUTSPackageName$5(name$5, is_uni_modules$5);
  const cls$5 = /* @__PURE__ */ initUTSIndexClassName$5(name$5, is_uni_modules$5);
  const checkHasIntegration = /* @__PURE__ */ initUTSProxyFunction$5(false, { moduleName: moduleName$5, moduleType: moduleType$5, errMsg: errMsg$5, main: true, package: pkg$5, class: cls$5, name: "checkHasIntegrationByJs", keepAlive: false, params: [], return: "" });
  const requestPremission = /* @__PURE__ */ initUTSProxyFunction$5(false, { moduleName: moduleName$5, moduleType: moduleType$5, errMsg: errMsg$5, main: true, package: pkg$5, class: cls$5, name: "requestPremissionByJs", keepAlive: false, params: [], return: "" });
  const getLocation = /* @__PURE__ */ initUTSProxyFunction$5(false, { moduleName: moduleName$5, moduleType: moduleType$5, errMsg: errMsg$5, main: true, package: pkg$5, class: cls$5, name: "getLocationByJs", keepAlive: false, params: [{ "name": "locationOptions", "type": "UTSSDKModulesUtsTencentgeolocationLocationOptionsJSONObject" }], return: "" });
  const watchPosition = /* @__PURE__ */ initUTSProxyFunction$5(false, { moduleName: moduleName$5, moduleType: moduleType$5, errMsg: errMsg$5, main: true, package: pkg$5, class: cls$5, name: "watchPositionByJs", keepAlive: false, params: [{ "name": "locationOptions", "type": "UTSSDKModulesUtsTencentgeolocationLocationOptionsJSONObject" }], return: "" });
  const clearWatch = /* @__PURE__ */ initUTSProxyFunction$5(false, { moduleName: moduleName$5, moduleType: moduleType$5, errMsg: errMsg$5, main: true, package: pkg$5, class: cls$5, name: "clearWatchByJs", keepAlive: false, params: [], return: "" });
  const { registerUTSInterface: registerUTSInterface$4, initUTSProxyClass: initUTSProxyClass$4, initUTSProxyFunction: initUTSProxyFunction$4, initUTSPackageName: initUTSPackageName$4, initUTSIndexClassName: initUTSIndexClassName$4, initUTSClassName: initUTSClassName$4 } = uni;
  const name$4 = "utsAnimationView";
  const moduleName$4 = "uts-animation-view";
  const moduleType$4 = "";
  const errMsg$4 = ``;
  const is_uni_modules$4 = true;
  const pkg$4 = /* @__PURE__ */ initUTSPackageName$4(name$4, is_uni_modules$4);
  const cls$4 = /* @__PURE__ */ initUTSIndexClassName$4(name$4, is_uni_modules$4);
  const checkHasLottieIntegration = /* @__PURE__ */ initUTSProxyFunction$4(false, { moduleName: moduleName$4, moduleType: moduleType$4, errMsg: errMsg$4, main: true, package: pkg$4, class: cls$4, name: "checkHasLottieIntegrationByJs", keepAlive: false, params: [], return: "" });
  const _sfc_main$e = {
    data() {
      return {
        title: "SDK集成示例",
        list: [
          {
            name: "腾讯定位sdk集成示例",
            function: "gotoTencentLocation"
          },
          {
            name: "Toast示例",
            url: "SDKIntegration/Toast/Toast"
          },
          {
            name: "Lottie动画示例",
            function: "gotoLottie"
          }
        ],
        arrowRightIcon: "/static/icons/arrow-right.png"
      };
    },
    methods: {
      goDetailPage(e) {
        if (e.function) {
          this[e.function]();
          return;
        }
        uni.navigateTo({
          url: `/pages/${e.url}`
        });
      },
      gotoLottie: function(e) {
        if (checkHasLottieIntegration()) {
          uni.navigateTo({
            url: "/pages/SDKIntegration/Lottie/index"
          });
        } else {
          uni.showToast({
            icon: "none",
            title: "需要在自定义基座中运行"
          });
        }
      },
      gotoTencentLocation: function(e) {
        let ret = checkHasIntegration();
        if (!ret) {
          uni.showToast({
            icon: "none",
            title: "需要在自定义基座中运行"
          });
        } else {
          uni.navigateTo({
            url: "/pages/SDKIntegration/TencentLocation/TencentLocation"
          });
        }
      },
      gotoTencentMap: function(e) {
        uni.navigateTo({
          url: "/pages/SDKIntegration/TencentMap/TencentMap"
        });
      }
    }
  };
  function _sfc_render$d(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", { class: "uni-container" }, [
      vue.createVNode(_component_page_head, { title: $data.title }, null, 8, ["title"]),
      (vue.openBlock(true), vue.createElementBlock(
        vue.Fragment,
        null,
        vue.renderList($data.list, (item, index) => {
          return vue.openBlock(), vue.createElementBlock("view", {
            class: "uni-panel",
            key: index
          }, [
            vue.createElementVNode("view", {
              class: vue.normalizeClass(["uni-panel-h", item.open ? "uni-panel-h-on" : ""]),
              onClick: ($event) => $options.goDetailPage(item),
              "hover-class": "uni-navigate-item-active"
            }, [
              vue.createElementVNode(
                "text",
                { class: "uni-panel-text" },
                vue.toDisplayString(item.name),
                1
                /* TEXT */
              ),
              vue.createElementVNode("image", {
                src: $data.arrowRightIcon,
                class: "uni-icon"
              }, null, 8, ["src"])
            ], 10, ["onClick"])
          ]);
        }),
        128
        /* KEYED_FRAGMENT */
      ))
    ]);
  }
  const PagesSDKIntegrationSDKIntegration = /* @__PURE__ */ _export_sfc(_sfc_main$e, [["render", _sfc_render$d], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SDKIntegration/SDKIntegration.vue"]]);
  const _sfc_main$d = {
    data() {
      return {
        title: "腾讯定位SDK集成示例"
      };
    },
    methods: {
      checkLocationPermission: function(e) {
        requestPremission();
      },
      testGetlocation: function(e) {
        let startRet = getLocation({
          geocode: true,
          success: function(response) {
            formatAppLog("log", "at pages/SDKIntegration/TencentLocation/TencentLocation.vue:49", response);
            var addressDesc = response.name + "-" + response.address;
            uni.showToast({
              title: "执行结果:" + addressDesc,
              icon: "none"
            });
          },
          fail: function(msg) {
            uni.showToast({
              title: msg,
              icon: "none"
            });
          }
        });
        if (!startRet) {
          uni.showToast({
            title: "定位启动失败，请检查配置",
            icon: "none"
          });
        }
      },
      testWatchPosition() {
        watchPosition({
          geocode: true,
          success: function(response) {
            formatAppLog("log", "at pages/SDKIntegration/TencentLocation/TencentLocation.vue:76", response);
            var addressDesc = response.name + "-" + response.address;
            uni.showToast({
              title: "执行结果:" + addressDesc,
              icon: "none"
            });
          },
          fail: function(msg) {
            uni.showToast({
              title: msg,
              icon: "none"
            });
          }
        });
      },
      testClearWatch() {
        clearWatch();
      }
    }
  };
  function _sfc_render$c(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createVNode(_component_page_head, { title: $data.title }, null, 8, ["title"]),
      vue.createElementVNode("view", { class: "uni-padding-wrap uni-common-mt" }, [
        vue.createElementVNode("view", { class: "uni-hello-text" }, " 1. 腾讯定位sdk需在腾讯地图官网申请key。 https://lbs.qq.com/ "),
        vue.createElementVNode("view", { class: "uni-hello-text" }, " 2. 按照readme文档配置apikey "),
        vue.createElementVNode("view", { class: "uni-hello-text" }, " 3. 需要制作自定义基座运行 ")
      ]),
      vue.createElementVNode("view", { class: "uni-btn-v uni-common-mt" }, [
        vue.createElementVNode("button", {
          type: "primary",
          onClick: _cache[0] || (_cache[0] = (...args) => $options.checkLocationPermission && $options.checkLocationPermission(...args))
        }, "请求定位权限"),
        vue.createElementVNode("button", {
          type: "primary",
          onClick: _cache[1] || (_cache[1] = (...args) => $options.testGetlocation && $options.testGetlocation(...args))
        }, "获取设备位置信息"),
        vue.createElementVNode("button", {
          type: "primary",
          onClick: _cache[2] || (_cache[2] = (...args) => $options.testWatchPosition && $options.testWatchPosition(...args))
        }, "监听设备位置信息"),
        vue.createElementVNode("button", {
          type: "primary",
          onClick: _cache[3] || (_cache[3] = (...args) => $options.testClearWatch && $options.testClearWatch(...args))
        }, "停止监听")
      ])
    ]);
  }
  const PagesSDKIntegrationTencentLocationTencentLocation = /* @__PURE__ */ _export_sfc(_sfc_main$d, [["render", _sfc_render$c], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SDKIntegration/TencentLocation/TencentLocation.vue"]]);
  const { registerUTSInterface: registerUTSInterface$3, initUTSProxyClass: initUTSProxyClass$3, initUTSProxyFunction: initUTSProxyFunction$3, initUTSPackageName: initUTSPackageName$3, initUTSIndexClassName: initUTSIndexClassName$3, initUTSClassName: initUTSClassName$3 } = uni;
  const name$3 = "utsToast";
  const moduleName$3 = "uts-toast";
  const moduleType$3 = "";
  const errMsg$3 = ``;
  const is_uni_modules$3 = true;
  const pkg$3 = /* @__PURE__ */ initUTSPackageName$3(name$3, is_uni_modules$3);
  const cls$3 = /* @__PURE__ */ initUTSIndexClassName$3(name$3, is_uni_modules$3);
  const showToast = /* @__PURE__ */ initUTSProxyFunction$3(false, { moduleName: moduleName$3, moduleType: moduleType$3, errMsg: errMsg$3, main: true, package: pkg$3, class: cls$3, name: "showToastByJs", keepAlive: false, params: [], return: "" });
  const _sfc_main$c = {
    data() {
      return {
        title: "Toast 示例"
      };
    },
    methods: {
      testToastShow() {
        let ret = showToast();
        if (!ret) {
          uni.showToast({
            icon: "none",
            title: "需要在自定义基座中运行"
          });
        }
      }
    }
  };
  function _sfc_render$b(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createVNode(_component_page_head, { title: $data.title }, null, 8, ["title"]),
      vue.createElementVNode("view", { class: "uni-padding-wrap uni-common-mt" }, [
        vue.createElementVNode("view", { class: "uni-hello-text" }, " 1.Android 平台需要自定义基座运行 ")
      ]),
      vue.createElementVNode("view", { class: "uni-padding-wrap uni-common-mt" }, [
        vue.createElementVNode("button", {
          onClick: _cache[0] || (_cache[0] = (...args) => $options.testToastShow && $options.testToastShow(...args))
        }, "调用 Toast 弹窗")
      ])
    ]);
  }
  const PagesSDKIntegrationToastToast = /* @__PURE__ */ _export_sfc(_sfc_main$c, [["render", _sfc_render$b], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SDKIntegration/Toast/Toast.vue"]]);
  const _sfc_main$b = {
    data() {
      return {
        title: "生命周期监听",
        text: "",
        selectImage: ""
      };
    },
    onLoad: function() {
      let that = this;
      initAppLifecycle(function(eventLog) {
        that.text = that.text += eventLog;
        that.text = that.text += "\n";
      });
    },
    methods: {
      testGoOtherActivity() {
        var that = this;
        let ret = goOtherActivity(function(file) {
          formatAppLog("log", "at pages/lifecycle/lifecycle.vue:46", file);
          that.selectImage = "file://" + file;
        });
        if (!ret) {
          uni.showToast({
            icon: "none",
            title: "请授予权限后重试"
          });
        }
      },
      testUnRegLifecycle() {
        unRegLifecycle();
      }
    }
  };
  function _sfc_render$a(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createVNode(_component_page_head, { title: $data.title }, null, 8, ["title"]),
      vue.createElementVNode("button", {
        onClick: _cache[0] || (_cache[0] = (...args) => $options.testGoOtherActivity && $options.testGoOtherActivity(...args))
      }, "跳转选择界面"),
      $data.selectImage ? (vue.openBlock(), vue.createElementBlock("image", {
        key: 0,
        src: $data.selectImage
      }, null, 8, ["src"])) : vue.createCommentVNode("v-if", true),
      vue.createElementVNode("button", {
        onClick: _cache[1] || (_cache[1] = (...args) => $options.testUnRegLifecycle && $options.testUnRegLifecycle(...args))
      }, "取消注册周期函数"),
      vue.createElementVNode("view", { class: "uni-padding-wrap uni-common-mt" }, [
        vue.createElementVNode("view", { class: "uni-hello-text" }, " 1. 当前页面已通过initAppLifecycle函数注册了生命周期监听。 "),
        vue.createElementVNode("view", { class: "uni-hello-text" }, " 2. 手动切换其他APP再返回，可在控制台和界面观察事件日志 ")
      ]),
      vue.createElementVNode("view", { class: "uni-padding-wrap uni-common-mt" }, [
        vue.createElementVNode("view", {
          class: "text-box",
          "scroll-y": "true"
        }, [
          vue.createElementVNode(
            "text",
            null,
            vue.toDisplayString($data.text),
            1
            /* TEXT */
          )
        ])
      ])
    ]);
  }
  const PagesLifecycleLifecycle = /* @__PURE__ */ _export_sfc(_sfc_main$b, [["render", _sfc_render$a], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/lifecycle/lifecycle.vue"]]);
  const _sfc_main$a = {
    data() {
      return {
        title: "资源加载示例",
        logo: ""
      };
    },
    onLoad: function() {
      this.logo = getLogoPath();
    }
  };
  function _sfc_render$9(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createVNode(_component_page_head, { title: $data.title }, null, 8, ["title"]),
      vue.createElementVNode("image", {
        src: $data.logo,
        mode: "aspectFit",
        style: { "width": "100%" }
      }, null, 8, ["src"])
    ]);
  }
  const PagesResourceResource = /* @__PURE__ */ _export_sfc(_sfc_main$a, [["render", _sfc_render$9], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/resource/resource.vue"]]);
  const _sfc_main$9 = {
    data() {
      return {
        title: "UTS进阶示例"
      };
    },
    methods: {
      /**
       * 测试添加View实例至顶层容器
       */
      testAddToDecorView: function() {
        addViewToDecorView();
      },
      /**
       * 测试移除顶层容器的View实例
       */
      testRemoveToDecorView: function() {
        removeViewToDecorView();
      }
    }
  };
  function _sfc_render$8(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createVNode(_component_page_head, {
        title: "DecorView示例",
        accordion: ""
      }),
      vue.createElementVNode("button", {
        onClick: _cache[0] || (_cache[0] = (...args) => $options.testAddToDecorView && $options.testAddToDecorView(...args))
      }, "添加TextView至视图顶层"),
      vue.createElementVNode("button", {
        onClick: _cache[1] || (_cache[1] = (...args) => $options.testRemoveToDecorView && $options.testRemoveToDecorView(...args))
      }, "移除视图顶层的TextView")
    ]);
  }
  const PagesAdvanceAndroidDecorview = /* @__PURE__ */ _export_sfc(_sfc_main$9, [["render", _sfc_render$8], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/advance/android/decorview.vue"]]);
  const _sfc_main$8 = {
    onUnload() {
      removeExampleImageView();
    },
    methods: {
      getResourcePath() {
        getResourcePath("/static/logo.png");
      }
    }
  };
  function _sfc_render$7(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createVNode(_component_page_head, {
        title: "资源路径获取示例",
        accordion: ""
      }),
      vue.createElementVNode("button", {
        onClick: _cache[0] || (_cache[0] = (...args) => $options.getResourcePath && $options.getResourcePath(...args))
      }, "获取本地资源路径")
    ]);
  }
  const PagesAdvanceIOSGetResourcePath = /* @__PURE__ */ _export_sfc(_sfc_main$8, [["render", _sfc_render$7], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/advance/iOS/getResourcePath.vue"]]);
  const _sfc_main$7 = {
    data() {
      return {};
    },
    methods: {
      /**
       * 测试添加View实例至顶层容器
       */
      testStart: function() {
        playAssetAudio();
      },
      /**
       * 测试移除顶层容器的View实例
       */
      testStop: function() {
        stopAssetAudio();
      }
    }
  };
  function _sfc_render$6(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createVNode(_component_page_head, {
        title: "asset 音频播放示例",
        accordion: ""
      }),
      vue.createElementVNode("button", {
        onClick: _cache[0] || (_cache[0] = (...args) => $options.testStart && $options.testStart(...args))
      }, "播放asset音频"),
      vue.createElementVNode("button", {
        onClick: _cache[1] || (_cache[1] = (...args) => $options.testStop && $options.testStop(...args))
      }, "停止播放asset音频")
    ]);
  }
  const PagesAdvanceAndroidAssetaudio = /* @__PURE__ */ _export_sfc(_sfc_main$7, [["render", _sfc_render$6], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/advance/android/assetaudio.vue"]]);
  const { registerUTSInterface: registerUTSInterface$2, initUTSProxyClass: initUTSProxyClass$2, initUTSProxyFunction: initUTSProxyFunction$2, initUTSPackageName: initUTSPackageName$2, initUTSIndexClassName: initUTSIndexClassName$2, initUTSClassName: initUTSClassName$2 } = uni;
  const name$2 = "utsScreenshotListener";
  const moduleName$2 = "uts-screenshot-listener";
  const moduleType$2 = "";
  const errMsg$2 = ``;
  const is_uni_modules$2 = true;
  const pkg$2 = /* @__PURE__ */ initUTSPackageName$2(name$2, is_uni_modules$2);
  const cls$2 = /* @__PURE__ */ initUTSIndexClassName$2(name$2, is_uni_modules$2);
  const onUserCaptureScreen = /* @__PURE__ */ initUTSProxyFunction$2(false, { moduleName: moduleName$2, moduleType: moduleType$2, errMsg: errMsg$2, main: true, package: pkg$2, class: cls$2, name: "onUserCaptureScreenByJs", keepAlive: false, params: [{ "name": "callback", "type": "UTSCallback", "default": "UTSNull" }], return: "" });
  const offUserCaptureScreen = /* @__PURE__ */ initUTSProxyFunction$2(false, { moduleName: moduleName$2, moduleType: moduleType$2, errMsg: errMsg$2, main: true, package: pkg$2, class: cls$2, name: "offUserCaptureScreenByJs", keepAlive: false, params: [{ "name": "callback", "type": "UTSCallback", "default": "UTSNull" }], return: "" });
  const _sfc_main$6 = {
    data() {
      return {
        screenImage: ""
      };
    },
    methods: {
      testScreenShotListen() {
        var that = this;
        onUserCaptureScreen(function(res) {
          formatAppLog("log", "at pages/SystemAPI/ScreenListen/screenlisten.vue:32", res);
          if (uni.getSystemInfoSync().platform == "android") {
            if (res.errCode == -1) {
              return;
            } else if (res.errCode == 0) {
              uni.showToast({
                icon: "none",
                title: "截屏监听已开启"
              });
            } else {
              uni.showToast({
                icon: "none",
                title: "捕获截屏事件"
              });
              that.screenImage = res.image;
            }
          } else {
            uni.showToast({
              icon: "none",
              title: "捕获截屏事件"
            });
          }
        });
        if (uni.getSystemInfoSync().platform != "android") {
          uni.showToast({
            icon: "none",
            title: "截屏监听已开启"
          });
        }
      },
      testScreenShotOff() {
        offUserCaptureScreen(function(res) {
          formatAppLog("log", "at pages/SystemAPI/ScreenListen/screenlisten.vue:73", res);
        });
        uni.showToast({
          icon: "none",
          title: "截屏监听已关闭"
        });
      }
    }
  };
  function _sfc_render$5(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createVNode(_component_page_head, {
        title: "监听系统截屏",
        accordion: ""
      }),
      vue.createElementVNode("button", {
        onClick: _cache[0] || (_cache[0] = (...args) => $options.testScreenShotListen && $options.testScreenShotListen(...args))
      }, "监听截屏事件"),
      vue.createElementVNode("button", {
        onClick: _cache[1] || (_cache[1] = (...args) => $options.testScreenShotOff && $options.testScreenShotOff(...args))
      }, "关闭截屏监听"),
      vue.createElementVNode("image", {
        src: $data.screenImage,
        mode: "aspectFit",
        style: { "margin-top": "10px" }
      }, null, 8, ["src"])
    ]);
  }
  const PagesSystemAPIScreenListenScreenlisten = /* @__PURE__ */ _export_sfc(_sfc_main$6, [["render", _sfc_render$5], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SystemAPI/ScreenListen/screenlisten.vue"]]);
  const { registerUTSInterface: registerUTSInterface$1, initUTSProxyClass: initUTSProxyClass$1, initUTSProxyFunction: initUTSProxyFunction$1, initUTSPackageName: initUTSPackageName$1, initUTSIndexClassName: initUTSIndexClassName$1, initUTSClassName: initUTSClassName$1 } = uni;
  const name$1 = "utsSyntaxcase";
  const moduleName$1 = "";
  const moduleType$1 = "";
  const errMsg$1 = ``;
  const is_uni_modules$1 = true;
  const pkg$1 = /* @__PURE__ */ initUTSPackageName$1(name$1, is_uni_modules$1);
  const cls$1 = /* @__PURE__ */ initUTSIndexClassName$1(name$1, is_uni_modules$1);
  registerUTSInterface$1("RequestTaskOptions", Object.assign({ moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, package: pkg$1, class: initUTSClassName$1(name$1, "RequestTaskByJsProxy", is_uni_modules$1) }, { "methods": { "abortByJs": { "async": false, "keepAlive": false, "params": [], "return": { "type": "interface", "options": "RequestTaskOptions" } }, "onCallbackByJs": { "async": false, "keepAlive": false, "params": [{ "name": "callback", "type": "UTSCallback" }] }, "syncByJs": { "async": false, "keepAlive": false, "params": [{ "name": "options", "type": "UTSSDKModulesUtsSyntaxcaseSyncOptionsJSONObject" }] } }, "props": ["url"], "setters": { "url": { "name": "url", "type": "string" } } }));
  const testSync = /* @__PURE__ */ initUTSProxyFunction$1(false, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "testSyncByJs", keepAlive: false, params: [{ "name": "msg", "type": "string" }], return: "" });
  const testSyncWithCallback = /* @__PURE__ */ initUTSProxyFunction$1(false, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "testSyncWithCallbackByJs", keepAlive: false, params: [{ "name": "opts", "type": "UTSSDKModulesUtsSyntaxcaseAsyncOptionsJSONObject" }], return: "" });
  const testAsync = /* @__PURE__ */ initUTSProxyFunction$1(true, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "testAsyncByJs", keepAlive: false, params: [{ "name": "opts", "type": "UTSSDKModulesUtsSyntaxcaseAsyncOptionsJSONObject" }], return: "" });
  const testAsyncParam3 = /* @__PURE__ */ initUTSProxyFunction$1(true, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "testAsyncParam3ByJs", keepAlive: false, params: [{ "name": "id", "type": "number" }, { "name": "name", "type": "string" }, { "name": "opts", "type": "UTSSDKModulesUtsSyntaxcaseAsyncOptionsJSONObject" }], return: "" });
  const Test = /* @__PURE__ */ initUTSProxyClass$1(Object.assign({ moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, package: pkg$1, class: initUTSClassName$1(name$1, "TestByJs", is_uni_modules$1) }, { "constructor": { "params": [{ "name": "id", "type": "number" }, { "name": "options", "type": "UTSSDKModulesUtsSyntaxcaseTestOptionsJSONObject" }] }, "methods": { "testClassSyncWithCallbackByJs": { "async": false, "keepAlive": false, "params": [{ "name": "opts", "type": "UTSSDKModulesUtsSyntaxcaseAsyncOptionsJSONObject" }] }, "testClassAsyncByJs": { "async": true, "keepAlive": false, "params": [{ "name": "opts", "type": "UTSSDKModulesUtsSyntaxcaseAsyncOptionsJSONObject" }] } }, "staticMethods": { "testClassStaticSyncWithCallbackByJs": { "async": false, "keepAlive": false, "params": [{ "name": "opts", "type": "UTSSDKModulesUtsSyntaxcaseAsyncOptionsJSONObject" }] }, "testClassStaticAsyncByJs": { "async": true, "keepAlive": false, "params": [{ "name": "opts", "type": "UTSSDKModulesUtsSyntaxcaseAsyncOptionsJSONObject" }] } }, "props": ["id", "name"], "staticProps": ["type"], "setters": { "id": { "name": "id", "type": "number" }, "name": { "name": "name", "type": "string" } }, "staticSetters": { "type": { "name": "type", "type": "string" } } }));
  const SetterTest = /* @__PURE__ */ initUTSProxyClass$1(Object.assign({ moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, package: pkg$1, class: initUTSClassName$1(name$1, "SetterTestByJs", is_uni_modules$1) }, { "constructor": { "params": [] }, "methods": {}, "staticMethods": {}, "props": ["_nickName", "nickName"], "staticProps": [], "setters": { "_nickName": { "name": "_nickName", "type": "string" }, "nickName": { "name": "value", "type": "string" } }, "staticSetters": {} }));
  const request = /* @__PURE__ */ initUTSProxyFunction$1(false, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "requestByJs", keepAlive: false, params: [{ "name": "url", "type": "string" }], return: { "type": "interface", "options": "RequestTaskOptions" } });
  const callKotlinMethodGetInfo = /* @__PURE__ */ initUTSProxyFunction$1(false, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "callKotlinMethodGetInfoByJs", keepAlive: false, params: [], return: "" });
  const callJavaMethodGetInfo = /* @__PURE__ */ initUTSProxyFunction$1(false, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "callJavaMethodGetInfoByJs", keepAlive: false, params: [], return: "" });
  const callKotlinCallbackUTS = /* @__PURE__ */ initUTSProxyFunction$1(false, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "callKotlinCallbackUTSByJs", keepAlive: true, params: [{ "name": "callback", "type": "UTSCallback" }], return: "" });
  const callKotlinStopCallbackUTS = /* @__PURE__ */ initUTSProxyFunction$1(false, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "callKotlinStopCallbackUTSByJs", keepAlive: false, params: [], return: "" });
  /* @__PURE__ */ initUTSProxyClass$1(Object.assign({ moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, package: pkg$1, class: initUTSClassName$1(name$1, "UTSAcvitiyLifeCycleCallbackByJs", is_uni_modules$1) }, { "constructor": { "params": [] }, "methods": { "onCreateByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "savedInstanceState", "type": "Bundle", "default": "UTSNull" }] }, "onResumeByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }] }, "onPreResumeByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }] }, "onStartByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }] }, "onPreStartByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }] } }, "staticMethods": {}, "props": [], "staticProps": [], "setters": {}, "staticSetters": {} }));
  /* @__PURE__ */ initUTSProxyClass$1(Object.assign({ moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, package: pkg$1, class: initUTSClassName$1(name$1, "UTSAcvitiyKeyEventCallbackByJs", is_uni_modules$1) }, { "constructor": { "params": [] }, "methods": { "onKeyDownByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "keyCode", "type": "Int" }, { "name": "event", "type": "KeyEvent", "default": "UTSNull" }] }, "onPreKeyDownByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "keyCode", "type": "Int" }, { "name": "event", "type": "KeyEvent", "default": "UTSNull" }] }, "onKeyLongPressByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "keyCode", "type": "Int" }, { "name": "event", "type": "KeyEvent", "default": "UTSNull" }] }, "onPreKeyLongPressByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "keyCode", "type": "Int" }, { "name": "event", "type": "KeyEvent", "default": "UTSNull" }] } }, "staticMethods": {}, "props": [], "staticProps": [], "setters": {}, "staticSetters": {} }));
  /* @__PURE__ */ initUTSProxyClass$1(Object.assign({ moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, package: pkg$1, class: initUTSClassName$1(name$1, "UTSActivityWindowCallbackByJs", is_uni_modules$1) }, { "constructor": { "params": [] }, "methods": { "dispatchPreKeyEventByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "event", "type": "KeyEvent", "default": "UTSNull" }] }, "dispatchKeyEventByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "event", "type": "KeyEvent", "default": "UTSNull" }] }, "onWindowAttributesChangedByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "attrs", "type": "" }] }, "onAttachedToWindowByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }] }, "onPanelClosedByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "featureId", "type": "Int" }, { "name": "menu", "type": "Menu" }] }, "onWindowStartingActionModeByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "callback", "type": "", "default": "UTSNull" }] }, "onProvideKeyboardShortcutsByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "data", "type": "MutableList", "default": "UTSNull" }, { "name": "menu", "type": "Menu", "default": "UTSNull" }, { "name": "deviceId", "type": "Int" }] }, "onPreWindowAttributesChangedByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "attrs", "type": "" }] }, "onPrePanelClosedByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "featureId", "type": "Int" }, { "name": "menu", "type": "Menu" }] } }, "staticMethods": {}, "props": [], "staticProps": [], "setters": {}, "staticSetters": {} }));
  /* @__PURE__ */ initUTSProxyClass$1(Object.assign({ moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, package: pkg$1, class: initUTSClassName$1(name$1, "UTSActivityCallbackByJs", is_uni_modules$1) }, { "constructor": { "params": [] }, "methods": { "onBackPressedByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }] }, "onPreBackPressedByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }] }, "onRequestPermissionsResultByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "requestCode", "type": "Int" }, { "name": "permissions", "type": "MutableList" }, { "name": "grantResults", "type": "IntArray" }] } }, "staticMethods": {}, "props": [], "staticProps": [], "setters": {}, "staticSetters": {} }));
  /* @__PURE__ */ initUTSProxyClass$1(Object.assign({ moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, package: pkg$1, class: initUTSClassName$1(name$1, "UTSActivityComponentCallbackByJs", is_uni_modules$1) }, { "constructor": { "params": [] }, "methods": { "onConfigurationChangedByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "newConfig", "type": "Configuration" }] }, "onPreConfigurationChangedByJs": { "async": false, "keepAlive": false, "params": [{ "name": "params", "type": "UniActivityParams" }, { "name": "newConfig", "type": "Configuration" }] } }, "staticMethods": {}, "props": [], "staticProps": [], "setters": {}, "staticSetters": {} }));
  const Scan = /* @__PURE__ */ initUTSProxyFunction$1(false, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "ScanByJs", keepAlive: false, params: [{ "name": "timeMillis", "type": "Number", "default": 6e4 }], return: "" });
  const Scan1 = /* @__PURE__ */ initUTSProxyFunction$1(false, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "Scan1ByJs", keepAlive: false, params: [{ "name": "timeMillis", "type": "Number" }], return: "" });
  const Scan2 = /* @__PURE__ */ initUTSProxyFunction$1(false, { moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, main: true, package: pkg$1, class: cls$1, name: "Scan2ByJs", keepAlive: false, params: [{ "name": "timeMillis", "type": "", "default": "UTSNull" }], return: "" });
  const myClass = /* @__PURE__ */ initUTSProxyClass$1(Object.assign({ moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, package: pkg$1, class: initUTSClassName$1(name$1, "myClassByJs", is_uni_modules$1) }, { "constructor": { "params": [] }, "methods": { "toByJs": { "async": false, "keepAlive": false, "params": [{ "name": "name", "type": "String" }] }, "to1ByJs": { "async": false, "keepAlive": false, "params": [{ "name": "name", "type": "String" }] } }, "staticMethods": {}, "props": [], "staticProps": [], "setters": {}, "staticSetters": {} }));
  const PromiseReturnDemo = /* @__PURE__ */ initUTSProxyClass$1(Object.assign({ moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, package: pkg$1, class: initUTSClassName$1(name$1, "PromiseReturnDemoByJs", is_uni_modules$1) }, { "constructor": { "params": [] }, "methods": { "test1ByJs": { "async": true, "keepAlive": false, "params": [] }, "test2ByJs": { "async": false, "keepAlive": false, "params": [] } }, "staticMethods": {}, "props": ["recordRet"], "staticProps": [], "setters": { "recordRet": { "name": "recordRet", "type": "number" } }, "staticSetters": {} }));
  /* @__PURE__ */ initUTSProxyClass$1(Object.assign({ moduleName: moduleName$1, moduleType: moduleType$1, errMsg: errMsg$1, package: pkg$1, class: initUTSClassName$1(name$1, "TestStaticByJs", is_uni_modules$1) }, { "constructor": { "params": [] }, "methods": {}, "staticMethods": {}, "props": [], "staticProps": ["test1", "test2"], "setters": {}, "staticSetters": { "test2": { "name": "value", "type": "string" } } }));
  let test;
  let id = 0;
  const _sfc_main$5 = {
    data() {
      return {
        testUtsSyncResult: null,
        testUtsSyncWithCallbackResult: {
          return: null,
          success: null,
          fail: null,
          complete: null
        },
        testUtsAsyncResult: {
          return: null,
          success: null,
          fail: null,
          complete: null
        },
        testUtsAsyncMulitParamResult: {
          return: null,
          success: null,
          fail: null,
          complete: null
        },
        testUtsClassConstructorResult: {
          callback: null
        },
        testUtsClassStaticPropResult: null,
        testUtsClassStaticSyncWithCallbackResult: {
          return: null,
          success: null,
          fail: null,
          complete: null
        },
        testUtsClassStaticAsyncResult: {
          return: null,
          success: null,
          fail: null,
          complete: null
        },
        testUtsClassPropResult: null,
        testUtsClassSyncWithCallbackResult: {
          return: null,
          success: null,
          fail: null,
          complete: null
        },
        testUtsClassAsyncResult: {
          return: null,
          success: null,
          fail: null,
          complete: null
        },
        testUtsClassInstanceResult: {
          prop: null,
          return: null,
          success: null,
          fail: null,
          complete: null,
          callback: null
        },
        testUtsClassSetterResult: null,
        testUtsReturnPromiseResult: null
      };
    },
    methods: {
      format(v) {
        return v == null ? "--" : v ? "通过" : "未通过";
      },
      testAll() {
        this.testUtsSync();
        this.testUtsSyncWithCallback();
        this.testUtsAsync();
        this.testUtsAsyncMulitParam();
        this.testUtsClassConstructor();
        this.testUtsClassStaticProp();
        this.testUtsClassStaticSyncWithCallback();
        this.testUtsClassStaticAsync();
        this.testUtsClassProp();
        this.testUtsClassSyncWithCallback();
        this.testUtsClassAsync();
        this.testUtsClassInstance();
        this.testUtsClassSetter();
        this.testUtsReturnPromise();
      },
      testUtsSync() {
        this.testUtsSyncResult = false;
        try {
          if (testSync("dcloud").msg === "hello dcloud") {
            this.testUtsSyncResult = true;
          }
        } catch (e) {
          formatAppLog("error", "at pages/SyntaxCase/index.vue:165", "testUtsSync", e);
        }
      },
      testUtsSyncWithCallback() {
        try {
          this.testUtsSyncWithCallbackResult.return = false;
          this.testUtsSyncWithCallbackResult.success = false;
          this.testUtsSyncWithCallbackResult.complete = false;
          if (testSyncWithCallback({
            type: "success",
            success: (res) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:178", "testSyncWithCallback.success.callback", res);
              this.testUtsSyncWithCallbackResult.success = true;
            },
            fail: (res) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:182", "testSyncWithCallback.fail.callback", res);
            },
            complete: (res) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:186", "testSyncWithCallback.complete.callback", res);
              this.testUtsSyncWithCallbackResult.complete = true;
            }
          }).name === "testSyncWithCallback") {
            this.testUtsSyncWithCallbackResult.return = true;
          }
        } catch (e) {
        }
      },
      async testUtsAsync() {
        this.testUtsAsyncResult.return = false;
        this.testUtsAsyncResult.success = false;
        this.testUtsAsyncResult.complete = false;
        try {
          const res = await testAsync({
            type: "success",
            success: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:204", "testAsync.success.callback", res2);
              this.testUtsAsyncResult.success = true;
            },
            fail: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:208", "testAsync.fail.callback", res2);
            },
            complete: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:211", "testAsync.complete.callback", res2);
              this.testUtsAsyncResult.complete = true;
            }
          });
          if (res.name === "testAsync") {
            this.testUtsAsyncResult.return = true;
          }
        } catch (e) {
        }
      },
      async testUtsAsyncMulitParam() {
        this.testUtsAsyncMulitParamResult.return = false;
        this.testUtsAsyncMulitParamResult.success = false;
        this.testUtsAsyncMulitParamResult.complete = false;
        try {
          const res = await testAsyncParam3(100, "hello", {
            type: "success",
            success: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:229", "testUtsAsyncMulitParam.success.callback", res2);
              this.testUtsAsyncMulitParamResult.success = true;
            },
            fail: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:233", "testUtsAsyncMulitParam.fail.callback", res2);
            },
            complete: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:236", "testUtsAsyncMulitParam.complete.callback", res2);
              this.testUtsAsyncMulitParamResult.complete = true;
            }
          });
          if (res.name === "testUtsAsyncMulitParam") {
            this.testUtsAsyncMulitParamResult.return = true;
          }
        } catch (e) {
        }
      },
      testUtsClassConstructor() {
        this.testUtsClassConstructorResult.callback = false;
        id++;
        test = new Test(id, {
          name: "name" + id,
          callback: (res) => {
            formatAppLog("log", "at pages/SyntaxCase/index.vue:251", res);
            this.testUtsClassConstructorResult.callback = true;
          }
        });
      },
      testUtsClassStaticProp() {
        this.testUtsClassStaticPropResult = false;
        if (Test.type === "Test") {
          this.testUtsClassStaticPropResult = true;
        }
      },
      testUtsClassStaticSyncWithCallback() {
        try {
          this.testUtsClassStaticSyncWithCallbackResult.return = false;
          this.testUtsClassStaticSyncWithCallbackResult.success = false;
          this.testUtsClassStaticSyncWithCallbackResult.complete = false;
          if (Test.testClassStaticSyncWithCallback({
            type: "success",
            success: (res) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:272", "testStaticSyncWithCallback.success.callback", res);
              this.testUtsClassStaticSyncWithCallbackResult.success = true;
            },
            fail: (res) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:276", "testStaticSyncWithCallback.fail.callback", res);
            },
            complete: (res) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:280", "testStaticSyncWithCallback.complete.callback", res);
              this.testUtsClassStaticSyncWithCallbackResult.complete = true;
            }
          }).name === "testSyncWithCallback") {
            this.testUtsClassStaticSyncWithCallbackResult.return = true;
          }
        } catch (e) {
        }
      },
      async testUtsClassStaticAsync() {
        this.testUtsClassStaticAsyncResult.return = false;
        this.testUtsClassStaticAsyncResult.success = false;
        this.testUtsClassStaticAsyncResult.complete = false;
        try {
          const res = await Test.testClassStaticAsync({
            type: "success",
            success: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:298", "testAsync.success.callback", res2);
              this.testUtsClassStaticAsyncResult.success = true;
            },
            fail: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:302", "testAsync.fail.callback", res2);
            },
            complete: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:305", "testAsync.complete.callback", res2);
              this.testUtsClassStaticAsyncResult.complete = true;
            }
          });
          if (res.name === "testAsync") {
            this.testUtsClassStaticAsyncResult.return = true;
          }
        } catch (e) {
        }
      },
      testUtsClassProp() {
        if (!test) {
          this.testUtsClassConstructor();
        }
        this.testUtsClassPropResult = false;
        if (test.id > 0) {
          this.testUtsClassPropResult = true;
        }
      },
      testUtsClassSyncWithCallback() {
        if (!test) {
          this.testUtsClassConstructor();
        }
        try {
          this.testUtsClassSyncWithCallbackResult.return = false;
          this.testUtsClassSyncWithCallbackResult.success = false;
          this.testUtsClassSyncWithCallbackResult.complete = false;
          if (test.testClassSyncWithCallback({
            type: "success",
            success: (res) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:336", "testSyncWithCallback.success.callback", res);
              this.testUtsClassSyncWithCallbackResult.success = true;
            },
            fail: (res) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:340", "testSyncWithCallback.fail.callback", res);
            },
            complete: (res) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:344", "testSyncWithCallback.complete.callback", res);
              this.testUtsClassSyncWithCallbackResult.complete = true;
            }
          }).name === "testSyncWithCallback") {
            this.testUtsClassSyncWithCallbackResult.return = true;
          }
        } catch (e) {
        }
      },
      async testUtsClassAsync() {
        if (!test) {
          this.testUtsClassConstructor();
        }
        this.testUtsClassAsyncResult.return = false;
        this.testUtsClassAsyncResult.success = false;
        this.testUtsClassAsyncResult.complete = false;
        try {
          const res = await test.testClassAsync({
            type: "success",
            success: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:365", "testAsync.success.callback", res2);
              this.testUtsClassAsyncResult.success = true;
            },
            fail: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:369", "testAsync.fail.callback", res2);
            },
            complete: (res2) => {
              formatAppLog("log", "at pages/SyntaxCase/index.vue:372", "testAsync.complete.callback", res2);
              this.testUtsClassAsyncResult.complete = true;
            }
          });
          formatAppLog("log", "at pages/SyntaxCase/index.vue:376", "res", res);
          if (res.name === "testAsync") {
            this.testUtsClassAsyncResult.return = true;
          }
        } catch (e) {
          formatAppLog("error", "at pages/SyntaxCase/index.vue:381", e);
        }
      },
      testUtsClassInstance() {
        this.testUtsClassInstanceResult.prop = false;
        this.testUtsClassInstanceResult.return = false;
        this.testUtsClassInstanceResult.success = false;
        this.testUtsClassInstanceResult.complete = false;
        this.testUtsClassInstanceResult.callback = false;
        const url = "https://dcloud.io/";
        const task = request(url);
        if (task.url === url && task.abort().url === url) {
          this.testUtsClassInstanceResult.prop = true;
        }
        task.onCallback((res2) => {
          if (res2 === "onCallback") {
            this.testUtsClassInstanceResult.callback = true;
          }
        });
        const res = task.sync({
          success: (res2) => {
            formatAppLog("log", "at pages/SyntaxCase/index.vue:403", "task.sync.success.callback", res2);
            this.testUtsClassInstanceResult.success = true;
          },
          fail: (res2) => {
            formatAppLog("log", "at pages/SyntaxCase/index.vue:407", "task.sync.fail.callback", res2);
          },
          complete: (res2) => {
            formatAppLog("log", "at pages/SyntaxCase/index.vue:410", "task.sync.complete.callback", res2);
            this.testUtsClassInstanceResult.complete = true;
          }
        });
        if (res === "sync") {
          this.testUtsClassInstanceResult.return = true;
        }
      },
      testUtsClassSetter() {
        this.testUtsClassSetterResult = false;
        try {
          let obj = new SetterTest();
          obj.nickName = "Tom";
          if (obj.nickName == "Tom") {
            this.testUtsClassSetterResult = true;
          }
        } catch (e) {
          formatAppLog("error", "at pages/SyntaxCase/index.vue:427", "testUtsClassSetter", e);
        }
      },
      testUtsReturnPromise() {
        this.testUtsReturnPromiseResult = false;
        try {
          let demo = new PromiseReturnDemo();
          demo.test1();
          demo.test2();
          if (demo.recordRet == 2) {
            this.testUtsReturnPromiseResult = true;
          }
        } catch (e) {
          formatAppLog("error", "at pages/SyntaxCase/index.vue:441", "testUtsClassSetter", e);
        }
      }
    }
  };
  function _sfc_render$4(_ctx, _cache, $props, $setup, $data, $options) {
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createElementVNode("button", {
        onClick: _cache[0] || (_cache[0] = (...args) => $options.testUtsSync && $options.testUtsSync(...args))
      }, "点击测试uts同步方法"),
      vue.createElementVNode(
        "view",
        null,
        "测试return： " + vue.toDisplayString($options.format($data.testUtsSyncResult)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[1] || (_cache[1] = (...args) => $options.testUtsSyncWithCallback && $options.testUtsSyncWithCallback(...args))
      }, " 点击测试uts带callback的同步方法 "),
      vue.createElementVNode(
        "view",
        null,
        "测试return：" + vue.toDisplayString($options.format($data.testUtsSyncWithCallbackResult.return)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试success：" + vue.toDisplayString($options.format($data.testUtsSyncWithCallbackResult.success)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试complete：" + vue.toDisplayString($options.format($data.testUtsSyncWithCallbackResult.complete)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[2] || (_cache[2] = (...args) => $options.testUtsAsync && $options.testUtsAsync(...args))
      }, "点击测试uts异步方法"),
      vue.createElementVNode(
        "view",
        null,
        "测试return：" + vue.toDisplayString($options.format($data.testUtsAsyncResult.return)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试success：" + vue.toDisplayString($options.format($data.testUtsAsyncResult.success)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试complete：" + vue.toDisplayString($options.format($data.testUtsAsyncResult.complete)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[3] || (_cache[3] = (...args) => $options.testUtsAsyncMulitParam && $options.testUtsAsyncMulitParam(...args))
      }, "点击测试uts异步方法-多参数"),
      vue.createElementVNode(
        "view",
        null,
        "测试return：" + vue.toDisplayString($options.format($data.testUtsAsyncMulitParamResult.return)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试success：" + vue.toDisplayString($options.format($data.testUtsAsyncMulitParamResult.success)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试complete：" + vue.toDisplayString($options.format($data.testUtsAsyncMulitParamResult.complete)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[4] || (_cache[4] = (...args) => $options.testUtsClassConstructor && $options.testUtsClassConstructor(...args))
      }, "点击测试uts class构造函数"),
      vue.createElementVNode(
        "view",
        null,
        "测试callback：" + vue.toDisplayString($options.format($data.testUtsClassConstructorResult.callback)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[5] || (_cache[5] = (...args) => $options.testUtsClassStaticProp && $options.testUtsClassStaticProp(...args))
      }, "点击测试uts class静态属性"),
      vue.createElementVNode(
        "view",
        null,
        "测试value：" + vue.toDisplayString($options.format($data.testUtsClassStaticPropResult)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[6] || (_cache[6] = (...args) => $options.testUtsClassStaticSyncWithCallback && $options.testUtsClassStaticSyncWithCallback(...args))
      }, " 点击测试uts class静态方法 "),
      vue.createElementVNode(
        "view",
        null,
        "测试return：" + vue.toDisplayString($options.format($data.testUtsClassStaticSyncWithCallbackResult.return)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试success：" + vue.toDisplayString($options.format($data.testUtsClassStaticSyncWithCallbackResult.success)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试complete：" + vue.toDisplayString($options.format($data.testUtsClassStaticSyncWithCallbackResult.complete)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[7] || (_cache[7] = (...args) => $options.testUtsClassStaticAsync && $options.testUtsClassStaticAsync(...args))
      }, "点击测试uts class静态异步方法"),
      vue.createElementVNode(
        "view",
        null,
        "测试return：" + vue.toDisplayString($options.format($data.testUtsClassStaticAsyncResult.return)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试success：" + vue.toDisplayString($options.format($data.testUtsClassStaticAsyncResult.success)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试complete：" + vue.toDisplayString($options.format($data.testUtsClassStaticAsyncResult.complete)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[8] || (_cache[8] = (...args) => $options.testUtsClassProp && $options.testUtsClassProp(...args))
      }, "点击测试uts class实例属性"),
      vue.createElementVNode(
        "view",
        null,
        "测试value：" + vue.toDisplayString($options.format($data.testUtsClassPropResult)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[9] || (_cache[9] = (...args) => $options.testUtsClassSyncWithCallback && $options.testUtsClassSyncWithCallback(...args))
      }, " 点击测试uts class实例方法 "),
      vue.createElementVNode(
        "view",
        null,
        "测试return：" + vue.toDisplayString($options.format($data.testUtsClassSyncWithCallbackResult.return)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试success：" + vue.toDisplayString($options.format($data.testUtsClassSyncWithCallbackResult.success)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试complete：" + vue.toDisplayString($options.format($data.testUtsClassSyncWithCallbackResult.complete)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[10] || (_cache[10] = (...args) => $options.testUtsClassAsync && $options.testUtsClassAsync(...args))
      }, "点击测试uts class实例异步方法"),
      vue.createElementVNode(
        "view",
        null,
        "测试return：" + vue.toDisplayString($options.format($data.testUtsClassAsyncResult.return)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试success：" + vue.toDisplayString($options.format($data.testUtsClassAsyncResult.success)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试complete：" + vue.toDisplayString($options.format($data.testUtsClassAsyncResult.complete)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[11] || (_cache[11] = (...args) => $options.testUtsClassInstance && $options.testUtsClassInstance(...args))
      }, "点击测试uts方法返回类实例"),
      vue.createElementVNode(
        "view",
        null,
        "测试prop：" + vue.toDisplayString($options.format($data.testUtsClassInstanceResult.prop)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试return：" + vue.toDisplayString($options.format($data.testUtsClassInstanceResult.return)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试success：" + vue.toDisplayString($options.format($data.testUtsClassInstanceResult.success)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试complete：" + vue.toDisplayString($options.format($data.testUtsClassInstanceResult.complete)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试callback：" + vue.toDisplayString($options.format($data.testUtsClassInstanceResult.callback)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[12] || (_cache[12] = (...args) => $options.testUtsClassSetter && $options.testUtsClassSetter(...args))
      }, "点击测试class 示例setter方法"),
      vue.createElementVNode(
        "view",
        null,
        "测试setter：" + vue.toDisplayString($options.format($data.testUtsClassSetterResult)),
        1
        /* TEXT */
      ),
      vue.createElementVNode(
        "view",
        null,
        "测试promise返回值：" + vue.toDisplayString($options.format($data.testUtsReturnPromiseResult)),
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[13] || (_cache[13] = (...args) => $options.testAll && $options.testAll(...args))
      }, "点击测试所有")
    ]);
  }
  const PagesSyntaxCaseIndex = /* @__PURE__ */ _export_sfc(_sfc_main$5, [["render", _sfc_render$4], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SyntaxCase/index.vue"]]);
  const _sfc_main$4 = {
    data() {
      return {};
    },
    methods: {
      inputArrayTest() {
        let ret = inputArray(["a", "b", "c"]);
        if (ret) {
          uni.showToast({
            title: "测试通过"
          });
        }
      },
      inputParamTest() {
        let ret = inputParam({
          title: "hello",
          array: ["1", "2", "3"]
        });
        if (ret) {
          uni.showToast({
            title: "测试通过"
          });
        }
      },
      returnArrayTest() {
        let ret = returnArray();
        formatAppLog("log", "at pages/SyntaxCase/paramTest.vue:55", JSON.stringify(ret));
        if ('["1","2","3"]' == JSON.stringify(ret)) {
          uni.showToast({
            title: "测试通过"
          });
        }
      },
      returnParamTest() {
        let ret = returnParam();
        if ('{"title":"returnParam","array":["1","2","3"]}' == JSON.stringify(ret)) {
          uni.showToast({
            title: "测试通过"
          });
        }
      },
      callbackArrayTest() {
        callbackArray(function(res) {
          if ('["8","8","8"]' == JSON.stringify(res)) {
            uni.showToast({
              title: "测试通过"
            });
          }
        });
      },
      callbackDefaultParamTest() {
        if (defaultParamFunc() == "789" && DefaultParamTest.execute() == "123" && new DefaultParamTest().execute2() == "456") {
          uni.showToast({
            title: "测试通过"
          });
        } else {
          uni.showToast({
            title: "测试失败"
          });
        }
      },
      callbackParamTest() {
        callbackParam(function(res) {
          if ('{"title":"callbackParam","array":["4","5","6"]}' == JSON.stringify(res)) {
            uni.showToast({
              title: "测试通过"
            });
          }
        });
      }
    }
  };
  function _sfc_render$3(_ctx, _cache, $props, $setup, $data, $options) {
    return vue.openBlock(), vue.createElementBlock("div", null, [
      vue.createElementVNode("button", {
        onClick: _cache[0] || (_cache[0] = (...args) => $options.inputArrayTest && $options.inputArrayTest(...args))
      }, "传入数组参数"),
      vue.createElementVNode("button", {
        onClick: _cache[1] || (_cache[1] = (...args) => $options.inputParamTest && $options.inputParamTest(...args))
      }, "传入复杂对象参数"),
      vue.createElementVNode("button", {
        onClick: _cache[2] || (_cache[2] = (...args) => $options.returnArrayTest && $options.returnArrayTest(...args))
      }, "返回数组参数"),
      vue.createElementVNode("button", {
        onClick: _cache[3] || (_cache[3] = (...args) => $options.returnParamTest && $options.returnParamTest(...args))
      }, "返回复杂对象参数"),
      vue.createElementVNode("button", {
        onClick: _cache[4] || (_cache[4] = (...args) => $options.callbackArrayTest && $options.callbackArrayTest(...args))
      }, "异步返回数组"),
      vue.createElementVNode("button", {
        onClick: _cache[5] || (_cache[5] = (...args) => $options.callbackParamTest && $options.callbackParamTest(...args))
      }, "异步返回复杂对象"),
      vue.createElementVNode("button", {
        onClick: _cache[6] || (_cache[6] = (...args) => $options.callbackDefaultParamTest && $options.callbackDefaultParamTest(...args))
      }, "默认值测试")
    ]);
  }
  const PagesSyntaxCaseParamTest = /* @__PURE__ */ _export_sfc(_sfc_main$4, [["render", _sfc_render$3], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SyntaxCase/paramTest.vue"]]);
  const { registerUTSInterface, initUTSProxyClass, initUTSProxyFunction, initUTSPackageName, initUTSIndexClassName, initUTSClassName } = uni;
  const name = "utsApiTest";
  const moduleName = "uts-test";
  const moduleType = "";
  const errMsg = ``;
  const is_uni_modules = true;
  const pkg = /* @__PURE__ */ initUTSPackageName(name, is_uni_modules);
  const cls = /* @__PURE__ */ initUTSIndexClassName(name, is_uni_modules);
  const getLog = /* @__PURE__ */ initUTSProxyFunction(false, { moduleName, moduleType, errMsg, main: true, package: pkg, class: cls, name: "getLogByJs", keepAlive: false, params: [{ "name": "logObject", "type": "", "default": "UTSNull" }], return: "" });
  const logObjectTest = /* @__PURE__ */ initUTSProxyFunction(false, { moduleName, moduleType, errMsg, main: true, package: pkg, class: cls, name: "logObjectTestByJs", keepAlive: false, params: [], return: "" });
  const logFunctionTest = /* @__PURE__ */ initUTSProxyFunction(false, { moduleName, moduleType, errMsg, main: true, package: pkg, class: cls, name: "logFunctionTestByJs", keepAlive: false, params: [], return: "" });
  const logFileTest = /* @__PURE__ */ initUTSProxyFunction(false, { moduleName, moduleType, errMsg, main: true, package: pkg, class: cls, name: "logFileTestByJs", keepAlive: false, params: [], return: "" });
  const logDateTest = /* @__PURE__ */ initUTSProxyFunction(false, { moduleName, moduleType, errMsg, main: true, package: pkg, class: cls, name: "logDateTestByJs", keepAlive: false, params: [], return: "" });
  const logClassTest = /* @__PURE__ */ initUTSProxyFunction(false, { moduleName, moduleType, errMsg, main: true, package: pkg, class: cls, name: "logClassTestByJs", keepAlive: false, params: [], return: "" });
  const _sfc_main$3 = {
    data() {
      return {
        testRet: ""
      };
    },
    methods: {
      doLogTest() {
        if (getLog("") != '{"type":"string","value":""}') {
          this.testRet = "测试失败1";
          return;
        }
        if (getLog("字符串打印测试") != '{"type":"string","value":"字符串打印测试"}') {
          this.testRet = "测试失败2";
          return;
        }
        if (getLog(2023) != '{"subType":"number","type":"Int","value":"2023"}') {
          this.testRet = "测试失败3";
          return;
        }
        if (logObjectTest() != '{"className":"uts.sdk.modules.utsApiTest.ParamOptions","subType":"object","__$originalPosition":"","type":"object","value":{"methods":[],"properties":[{"name":"array","subType":"array","className":"io.dcloud.uts.UTSArray","type":"object","value":{"properties":[{"name":{"value":{"value":0}},"type":"string","value":"1"},{"name":{"value":{"value":1}},"type":"string","value":"2"},{"name":{"value":{"value":2}},"type":"string","value":"3"}]}},{"name":"title","type":"string","value":"logObjectTest"}]}}') {
          this.testRet = "测试失败5";
          return;
        }
        if (logFunctionTest() != '{"parameter":[],"type":"function"}') {
          this.testRet = "测试失败6";
          return;
        }
        if (logClassTest() != '{"className":"uts.sdk.modules.utsApiTest.C","subType":"object","__$originalPosition":"","type":"object","value":{"methods":[],"properties":[{"name":"name","type":"string","value":"ccc"},{"parameter":["string"],"name":"sayBye","type":"function"}]}}') {
          this.testRet = "测试失败7";
          return;
        }
        if (logFileTest() != '{"className":"java.io.File","subType":"object","type":"object","value":{"methods":[],"properties":[]}}') {
          this.testRet = "测试失败8";
          return;
        }
        if (logDateTest() != '{"className":"io.dcloud.uts.Date","subType":"date","type":"object","value":"Sat Aug 08 1998 08:00:00 GMT+0800"}') {
          this.testRet = "测试失败9";
          return;
        }
        this.testRet = "测试完成";
      }
    }
  };
  function _sfc_render$2(_ctx, _cache, $props, $setup, $data, $options) {
    return vue.openBlock(), vue.createElementBlock("div", null, [
      vue.createElementVNode("button", {
        onClick: _cache[0] || (_cache[0] = (...args) => $options.doLogTest && $options.doLogTest(...args))
      }, "打印测试"),
      vue.createElementVNode(
        "text",
        null,
        vue.toDisplayString($data.testRet),
        1
        /* TEXT */
      )
    ]);
  }
  const PagesSyntaxCaseConsoleTest = /* @__PURE__ */ _export_sfc(_sfc_main$3, [["render", _sfc_render$2], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SyntaxCase/consoleTest.vue"]]);
  const _sfc_main$2 = {
    data() {
      return {
        title: "UTS混编示例",
        memInfo: ""
      };
    },
    methods: {
      callKotlinMethodGetInfoTest: function() {
        let phoneInfo = callKotlinMethodGetInfo();
        uni.showToast({
          title: phoneInfo
        });
      },
      callJavaMethodGetInfoTest: function() {
        let javaInfo = callJavaMethodGetInfo();
        uni.showToast({
          title: javaInfo
        });
      },
      kotlinMemListenTest: function() {
        callKotlinCallbackUTS((ret) => {
          this.memInfo = ret;
        });
      },
      kotlinStopMemListenTest: function() {
        callKotlinStopCallbackUTS();
      }
    }
  };
  function _sfc_render$1(_ctx, _cache, $props, $setup, $data, $options) {
    const _component_page_head = resolveEasycom(vue.resolveDynamicComponent("page-head"), __easycom_0);
    return vue.openBlock(), vue.createElementBlock("view", null, [
      vue.createVNode(_component_page_head, { title: $data.title }, null, 8, ["title"]),
      vue.createElementVNode("view", { class: "uni-btn-v uni-common-mt" }, [
        vue.createElementVNode("button", {
          onClick: _cache[0] || (_cache[0] = (...args) => $options.callKotlinMethodGetInfoTest && $options.callKotlinMethodGetInfoTest(...args))
        }, "调用kotlin方法"),
        vue.createElementVNode("button", {
          onClick: _cache[1] || (_cache[1] = (...args) => $options.callJavaMethodGetInfoTest && $options.callJavaMethodGetInfoTest(...args))
        }, "调用java方法(需自定义基座)"),
        vue.createElementVNode("view", { style: { "height": "10px", "width": "100%" } }),
        vue.createElementVNode("button", {
          onClick: _cache[2] || (_cache[2] = (...args) => $options.kotlinMemListenTest && $options.kotlinMemListenTest(...args))
        }, "kotlin监听内存并持续回调"),
        vue.createElementVNode("button", {
          onClick: _cache[3] || (_cache[3] = (...args) => $options.kotlinStopMemListenTest && $options.kotlinStopMemListenTest(...args))
        }, "停止监听"),
        vue.createElementVNode(
          "text",
          null,
          vue.toDisplayString($data.memInfo),
          1
          /* TEXT */
        )
      ])
    ]);
  }
  const PagesSyntaxCaseMixNativeCode = /* @__PURE__ */ _export_sfc(_sfc_main$2, [["render", _sfc_render$1], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SyntaxCase/MixNativeCode.vue"]]);
  const _sfc_main$1 = {
    data() {
      return {
        ret: "",
        // 将uts的class实例放进data里，测试响应式包装后是否有问题
        user1: new User("张三", 20)
      };
    },
    methods: {
      defaultValueTest() {
        const myClassInit = new myClass();
        if (Scan() != 6e4) {
          this.ret = "测试失败1";
        }
        if (Scan(100) != 100) {
          this.ret = "测试失败2";
        }
        if (Scan1() != null) {
          this.ret = "测试失败3";
        }
        if (Scan1(100) != 100) {
          this.ret = "测试失败4";
        }
        let ret5 = Scan2();
        if (ret5 != "null") {
          formatAppLog("log", "at pages/SyntaxCase/instanceTest.vue:49", ret5);
          this.ret = "测试失败5";
        }
        if (Scan2(100) != 100) {
          this.ret = "测试失败6";
        }
        if (myClassInit.to("123") != 123) {
          this.ret = "测试失败7";
        }
      },
      instanceCreate() {
        const user2 = new User("李四", 30);
        const user3 = new User("王五", 40);
        let userText1 = this.user1.describeSelf();
        let userText2 = user2.describeSelf();
        let userText3 = user3.describeSelf();
        if (userText1 == userText2 || userText1 == userText3 || userText2 == userText3) {
          this.ret = "测试未通过";
        } else {
          this.ret = "测试通过";
        }
      }
    }
  };
  function _sfc_render(_ctx, _cache, $props, $setup, $data, $options) {
    return vue.openBlock(), vue.createElementBlock("div", null, [
      vue.createTextVNode(
        vue.toDisplayString($data.ret) + " ",
        1
        /* TEXT */
      ),
      vue.createElementVNode("button", {
        onClick: _cache[0] || (_cache[0] = (...args) => $options.instanceCreate && $options.instanceCreate(...args))
      }, "多实例创建测试"),
      vue.createElementVNode("button", {
        onClick: _cache[1] || (_cache[1] = (...args) => $options.defaultValueTest && $options.defaultValueTest(...args))
      }, "默认值测试")
    ]);
  }
  const PagesSyntaxCaseInstanceTest = /* @__PURE__ */ _export_sfc(_sfc_main$1, [["render", _sfc_render], ["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/pages/SyntaxCase/instanceTest.vue"]]);
  __definePage("pages/index/index", PagesIndexIndex);
  __definePage("pages/index/basicTest", PagesIndexBasicTest);
  __definePage("pages/advance/advance", PagesAdvanceAdvance);
  __definePage("pages/SystemAPI/SystemAPI", PagesSystemAPISystemAPI);
  __definePage("pages/SystemAPI/Alert/alert", PagesSystemAPIAlertAlert);
  __definePage("pages/SDKIntegration/SDKIntegration", PagesSDKIntegrationSDKIntegration);
  __definePage("pages/SDKIntegration/TencentLocation/TencentLocation", PagesSDKIntegrationTencentLocationTencentLocation);
  __definePage("pages/SDKIntegration/Toast/Toast", PagesSDKIntegrationToastToast);
  __definePage("pages/lifecycle/lifecycle", PagesLifecycleLifecycle);
  __definePage("pages/resource/resource", PagesResourceResource);
  __definePage("pages/advance/android/decorview", PagesAdvanceAndroidDecorview);
  __definePage("pages/advance/iOS/getResourcePath", PagesAdvanceIOSGetResourcePath);
  __definePage("pages/advance/android/assetaudio", PagesAdvanceAndroidAssetaudio);
  __definePage("pages/SystemAPI/ScreenListen/screenlisten", PagesSystemAPIScreenListenScreenlisten);
  __definePage("pages/SyntaxCase/index", PagesSyntaxCaseIndex);
  __definePage("pages/SyntaxCase/paramTest", PagesSyntaxCaseParamTest);
  __definePage("pages/SyntaxCase/consoleTest", PagesSyntaxCaseConsoleTest);
  __definePage("pages/SyntaxCase/MixNativeCode", PagesSyntaxCaseMixNativeCode);
  __definePage("pages/SyntaxCase/instanceTest", PagesSyntaxCaseInstanceTest);
  const _sfc_main = {
    onLaunch: function() {
      formatAppLog("log", "at App.vue:8", "App Launch");
    },
    onShow: function() {
      formatAppLog("log", "at App.vue:11", "App Show");
    },
    onHide: function() {
      formatAppLog("log", "at App.vue:14", "App Hide");
    },
    onExit() {
      formatAppLog("log", "at App.vue:35", "App Exit");
    }
  };
  const App = /* @__PURE__ */ _export_sfc(_sfc_main, [["__file", "/Users/klein/Desktop/Klein/ISP/UNI/uni-pub/App.vue"]]);
  function createApp() {
    const app = vue.createVueApp(App);
    return {
      app
    };
  }
  const { app: __app__, Vuex: __Vuex__, Pinia: __Pinia__ } = createApp();
  uni.Vuex = __Vuex__;
  uni.Pinia = __Pinia__;
  __app__.provide("__globalStyles", __uniConfig.styles);
  __app__._component.mpType = "app";
  __app__._component.render = () => {
  };
  __app__.mount("#app");
})(Vue);
