import { RequestTask, SyncOptions, AsyncOptions, SyntaxResult, SyncResult, TestOptions } from "./interface.uts";
import { log } from "./utils.uts";


import { UTSPromiseAggregateError, UTSPromiseFulfilledResult, UTSPromiseRejectedResult} from "DCloudUTSFoundation";


/**
 * 导出一个属性
 */
export const MAX = 100;

/**
 * 导出一个同步方法
 * @returns
 */
export function testSync(msg : string) : SyncResult {
  __f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:18',"log test");
  log("log test1");

  const res : SyncResult = {
    msg: `hello ${msg}`
  }
  return res
  // return {
  //   msg: `hello ${msg}`,
  // };
}
/**
 * 导出一个同步方法（触发了数组越界异常）
 */
export function testSyncError() {
  const arr : string[] = [];
  __f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:34',arr[1]);
}
/**
 * 导出一个带callback的同步方法
 * @param opts
 */
export function testSyncWithCallback(opts : AsyncOptions) : SyntaxResult {
  if (opts.type == "success") {
    opts.success("success");
  } else {
    opts.fail("fail");
  }
  opts.complete("complete");

  const res : SyntaxResult = {
    name: "testSyncWithCallback"
  }
  return res;
  // return { name: "testSyncWithCallback" };
}



async function testAwaitPromise(res : SyntaxResult) : Promise<SyntaxResult> {
  return await new Promise(function (resolve : (res : SyntaxResult) => void) {
    setTimeout(() => {
      resolve(res)
    }, 2000)
  })
}
/**
 * 导出一个异步方法
 * @returns
 */
export async function testAsync(opts : AsyncOptions) : Promise<SyntaxResult> {
  if (opts.type == "success") {
    opts.success("success");
  } else {
    opts.fail("fail");
  }
  opts.complete("complete");

  const res : SyntaxResult = {
    name: "testAsync"
  }
  return await testAwaitPromise(res);
  // return { name: "testAsync" };
}


export async function testAsyncParam3(id : number, name : string, opts : AsyncOptions) : Promise<SyntaxResult> {
  __f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:85',"id", id, "name", name)
  if (opts.type == "success") {
    opts.success("success");
  } else {
    opts.fail("fail");
  }
  opts.complete("complete");

  const res : SyntaxResult = {
    name: "testUtsAsyncMulitParam"
  }
  
  const a = await 1
  __f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:98',a, a == 1)
  const b: string | null = null
  const ret = await b
  __f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:101',ret, ret == null)
  return await testAwaitPromise(res);
  // return { name: "testAsync" };
}


export class Test {
  id : number;
  name : string;
  
  static type : string = "Test";
  constructor(id : number, options : TestOptions) {
    this.id = id;
    this.name = options.name;
    options.callback("Test.constructor");
  }
  static testClassStaticSyncWithCallback(opts : AsyncOptions) : SyntaxResult {
    return testSyncWithCallback(opts);
  }
  static async testClassStaticAsync(opts : AsyncOptions) : Promise<SyntaxResult> {
    const res = await testAsync(opts);
    return res;
  }
  testClassSyncWithCallback(opts : AsyncOptions) : SyntaxResult {
    return testSyncWithCallback(opts);
  }
  async testClassAsync(opts : AsyncOptions) : Promise<SyntaxResult> {
    const res = await testAsync(opts);
    return res;
  }
}



































































































export class SetterTest {
  
  private _nickName: string = '';
  
  get nickName (): string {
    __f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:236','get nickName');
    return this._nickName;
  }
  set nickName (value: string) {
    __f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:240','set nickName');
    this._nickName = value;
  }
  
}

class RequestTaskImpl implements RequestTask {
  url : string
  constructor(url : string) {
    this.url = url
  }
  abort() : RequestTask {
    return this
  }
  onCallback(callback : (res : string) => void) {
    callback("onCallback")
  }
  sync(options : SyncOptions) : string {
    options.success?.("success")
    options.complete?.("success")
    return "sync"
  }
}

export function request(url : string) : RequestTask | null {
  return new RequestTaskImpl(url)
}














































































































































































export function Scan(timeMillis : Number = 60000):number {
	return timeMillis
}

export function Scan1(timeMillis ?: Number):string {

	if(timeMillis == null){
		return "null"
	}
	return timeMillis!.toString()
}

export function Scan2(timeMillis ?: Number | null):string {

	if(timeMillis == null){
		return "null"  
	}
	return timeMillis!.toString()
}

export class myClass {
	constructor() {
		
	}
	
	to(name: String):string {
		__f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:467',name);
		return name
	}
  
	to1(name?: String):string {
		if(name == null){
			return "null"
		}
		return name!
	}
}

export class PromiseReturnDemo {
	
	recordRet:number = 0
	
  constructor() { }
  test1() : Promise<boolean> {
	this.recordRet += 1
	__f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:486','test1',this.recordRet)
    return Promise.resolve(true);
  }
  test2() : void {
	this.recordRet += 1
    __f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:491','test2',this.recordRet)
  }
}



export type ReadFileOptions = {
	url: string,
	success: (res: ArrayBuffer) => void,
	fail:(code: number) => void
}

export function testBigArrayBuffer(option: ReadFileOptions) {
  let absolutePath = UTSiOS.convert2AbsFullPath(option.url)
	ReadFile.readFile(absolutePath, (res: ArrayBuffer | null, code: number) => {
		if (code == 0 && res != null) {
			option.success(res!)  
		}else {
			option.fail(code)
		}
	})  
}

export function testArrayBufferParam(p: ArrayBuffer) {
	let dataView = new DataView(p)
	__f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:516',dataView.getInt16(1)) 
}
   
export type CustomArrayOptions = {
	a: string,
	b: boolean,
	c: ArrayBuffer  
}
         
export function testMultyArrayBufferParam(option: CustomArrayOptions) {
	__f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:526',option.a)      
	__f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:527',option.b)
	let dataView = new DataView(option.c)
	__f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:529',dataView.getInt16(1)) 
}


export type TestArrayBufferResult = {
	a: string,
	b: ArrayBuffer
	c: TestNestedArrayBufferR
}

export type TestNestedArrayBufferR = {
	e: string,
	f: ArrayBuffer
}


export function testMultyReturnBuffer(): TestArrayBufferResult {
	let buffer = new ArrayBuffer(16)
	let dataView = new DataView(buffer)
	dataView.setInt16(1, 420)
	
	let brr: TestNestedArrayBufferR = {
		e: "233333",
		f: buffer
	}
	let ret: TestArrayBufferResult = {
		a: "11111",
		b: buffer,
		c: brr
	}
	
	return ret
}

export function testReturnedArrayBuffer(): ArrayBuffer {
	let buffer = new ArrayBuffer(16)
	let dataView = new DataView(buffer)
	dataView.setInt16(1, 42)
	return buffer
}



export class TestStatic {
  static get test1(): string {
    return "test1";
  }
  static get test2(): string {
    return "test2";
  }
  static set test2(value: string) {
    __f__('log','at uni_modules/uts-syntaxcase/utssdk/index.uts:580',value)
  }
}