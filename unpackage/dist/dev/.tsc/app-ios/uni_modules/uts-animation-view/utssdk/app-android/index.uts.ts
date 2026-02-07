
/**
 * 判断当前的基座是否已经集成了sdk, 即是否是自定义基座
 */
export function checkHasLottieIntegration():boolean{
	
	let hasIntegration =  true
	try{
		let xClass = Class.forName("com.airbnb.lottie.LottieDrawable")
		__f__('log','at uni_modules/uts-animation-view/utssdk/app-android/index.uts:10',xClass);
	}catch(e:Exception){
		hasIntegration = false;
	}
	
	if(!hasIntegration){
		return false;
	}
	
	return true
}
