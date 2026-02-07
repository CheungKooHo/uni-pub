//
//
//
//
//
import { UIView } from 'UIKit';
//原生提供以下属性或方法的实现  
export default {
    name: "uts-hello-container",
    NVLoad(): UIView {
        let view = new UIView();
        return view;
    }
};
/*
    <view>
        <slot></slot>
    </view>
*/ 
//# sourceMappingURL=container.vue.map