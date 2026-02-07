import {
  describe,
  test,
  expect,
  Result
} from './tests.uts'

export class TUint32Array {
  test() {

    this.testuint32();
    this.testConstructor();
    this.testSet();
    this.testCopyWith();
    this.testEvery();
    this.testFill();
    this.testFilter();
    this.find();
    this.findIndex();
    this.foreach();
    this.iterator();
    this.includes();
    this.indexOf();
    this.join();
    this.keys();
    this.map();
    this.reduce();
    this.reduceRight();
    this.reverse();
    this.slice();
    this.sort();
    this.subarray();
    this.values();
    this.arrayBufferSlice();

  }

  from() {
    // #TEST Uint32Array.from
    var array = Uint32Array.from([1, 2, 3], (v : number, _ : number) : number => v + v);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:41',array.toString()); // '2,4,6'
    // #END
    expect(array.toString()).toEqual('2,4,6');
  }
  of() {
    // #TEST Uint32Array.of
    var array = Uint32Array.of(1, 2, 3)
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:48',array.toString()); // '1,2,3'
    // #END
    expect(array.toString()).toEqual("1,2,3");
  }
  testuint32() {
    let uint32 = new Uint32Array(2);
    uint32[0] = 42;
    expect(uint32[0]).toEqual(42);
    expect(uint32.length).toEqual(2);
    expect(Uint32Array.BYTES_PER_ELEMENT).toEqual(4);

    let x = new Uint32Array([21, 31, 3]);
    expect(x[1]).toEqual(31);

    let y = new Uint32Array(x);
    expect(y[0]).toEqual(21);

    let buffer = new ArrayBuffer(16);
    let z = new Uint32Array(buffer, 2, 4);
    expect(z.byteOffset).toEqual(2);
    expect(z.length).toEqual(4);
  }

  testConstructor() {
    let buffer = new ArrayBuffer(16);
    let uint32 = new Uint32Array(buffer);
    uint32[1] = 42;
    expect(uint32.toString()).toEqual("0,42,0,0");
  }

  testSet() {
    // #TEST Uint32Array.set
    let uint32 = new Uint32Array(8);
    var array = [1, 2, 3];
    uint32.set(array, 1);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:83',uint32.toString()); // "0,1,2,3,0,0,0,0"
    // #END
    expect(uint32.toString()).toEqual("0,1,2,3,0,0,0,0");
  }

  testCopyWith() {
    // #TEST Uint32Array.copyWithin
    let uint32 = new Uint32Array(8);
    uint32.set([1, 2, 3], 1);
    uint32.copyWithin(3, 0, 3);
    let result2 = uint32.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:94',result2); // "0,1,2,0,1,2,0,0"

    // #END
    expect(result2).toEqual("0,1,2,0,1,2,0,0");
  }

  testEvery() {
    // #TEST Uint32Array.every
    let result = new Uint32Array([12, 5, 8, 130, 44]).every((value : number, _ : number, _a : Uint32Array) : boolean => value < 40);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:103',result); // false
    // #END
    expect(result).toEqual(false);
  }
  testFill() {
    // #TEST Uint32Array.fill
    let uint32 = new Uint32Array([1, 2, 3]).fill(4);
    let result1 = uint32.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:111',result1); // "4,4,4"

    uint32 = new Uint32Array([1, 2, 3]).fill(4, 1);
    let result2 = uint32.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:115',result2); // "1,4,4"

    uint32 = new Uint32Array([1, 2, 3]).fill(4, 1, 2);
    let result3 = uint32.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:119',result3); // "1,4,3"

    uint32 = new Uint32Array([1, 2, 3]).fill(4, 1, 1);
    let result4 = uint32.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:123',result4); // "1,2,3"

    uint32 = new Uint32Array([1, 2, 3]).fill(4, -3, -2);
    let result5 = uint32.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:127',result5); // "4,2,3"

    // #END
    expect(result1).toEqual("4,4,4");
    expect(result2).toEqual("1,4,4");
    expect(result3).toEqual("1,4,3");
    expect(result4).toEqual("1,2,3");
    expect(result5).toEqual("4,2,3");
  }


  testFilter() {
    // #TEST Uint32Array.filter
    let uint32 = new Uint32Array([12, 5, 8, 44]).filter((value : number, _ : number, _a : Uint32Array) : boolean => value >= 10);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:141',uint32.toString()); // "12,44"
    // #END
    expect(uint32.toString()).toEqual("12,44");
  }

  find() {
    // #TEST Uint32Array.find
    let uint32 = new Uint32Array([4, 5, 8, 12]);
    let res = uint32.find((value : number, _ : number, _a : Uint32Array) : boolean => value > 5);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:150',res); // 8
    // #END
    expect(res).toEqual(8);
  }

  findIndex() {
    // #TEST Uint32Array.findIndex
    let uint32 = new Uint32Array([4, 6, 8, 12]);

    let res1 = uint32.findIndex((value : number, _ : number, _a : Uint32Array) : boolean => value > 100);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:160',res1); // -1

    let res2 = new Uint32Array([4, 6, 7, 120]).findIndex((value : number, _ : number, _a : Uint32Array) : boolean => value > 100);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:163',res2); // 3

    // #END
    expect(res1).toEqual(-1);
    expect(res2).toEqual(3);
  }


  foreach() {
    // #TEST Uint32Array.forEach
    new Uint32Array([0, 1, 2, 3]).forEach((value : number, index : number, _a : Uint32Array) => {
      __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:174',`a[${index}] = ${value}`);
    });
    // #END
  }

  iterator() {
    // #TEST Uint32Array.entries
    let arr = new Uint32Array([10, 20, 30, 40, 50]);
    let entries = arr.entries();
    let entry = entries.next().value;




    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:188',entry![1]); // 10

    // #END




    expect(entry![1]).toEqual(10);

  }

  includes() {
    // #TEST Uint32Array.includes
    let uint32 = new Uint32Array([1, 2, 3]);

    let res1 = uint32.includes(2);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:204',res1); // true

    let res2 = uint32.includes(4);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:207',res2); // false

    let res3 = uint32.includes(3, 3);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:210',res3); // false

    // #END
    expect(res1).toEqual(true);
    expect(res2).toEqual(false);
    expect(res3).toEqual(false);
  }


  indexOf() {
    // #TEST Uint32Array.indexOf
    let uint32 = new Uint32Array([2, 5, 9]);

    let res1 = uint32.indexOf(2);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:224',res1); // 0

    let res2 = uint32.indexOf(7);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:227',res2); // -1

    let res3 = uint32.indexOf(9, 2);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:230',res3); // 2

    let res4 = uint32.indexOf(2, -1);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:233',res4); // -1

    let res5 = uint32.indexOf(2, -3);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:236',res5); // 0

    // #END
    expect(res1).toEqual(0);
    expect(res2).toEqual(-1);
    expect(res3).toEqual(2);
    expect(res4).toEqual(-1);
    expect(res5).toEqual(0);
  }

  join() {
    // #TEST Uint32Array.join
    let uint32 = new Uint32Array([1, 2, 3]);

    let res1 = uint32.join();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:251',res1); // "1,2,3"

    let res2 = uint32.join(" / ");
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:254',res2); // "1 / 2 / 3"

    let res3 = uint32.join("");
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:257',res3); // "123"

    // #END
    expect(res1).toEqual("1,2,3");
    expect(res2).toEqual("1 / 2 / 3");
    expect(res3).toEqual("123");
  }


  keys() {
    // #TEST Uint32Array.keys
    let arr = new Uint32Array([10, 20, 30, 40, 50]);
    let keys = arr.keys();
    let value = keys.next().value
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:271',value); // 0
    // #END
    expect(value).toEqual(0);
  }


  map() {
    // #TEST Uint32Array.map
    let numbers = new Uint32Array([1, 4, 9]);
    let doubles = numbers.map((value : number, _ : number, _a : Uint32Array) : number => value * 2);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:281',numbers.toString()); // "1,4,9"
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:282',doubles.toString()); // "2,8,18"
    // #END
    expect(doubles.toString()).toEqual("2,8,18");
  }

  reduce() {
    // #TEST Uint32Array.reduce
    let total = new Uint32Array([0, 1, 2, 3]);

    let res1 = total.reduce((accumulator : number, currentValue : number, _ : number, _a : Uint32Array) : number => accumulator + currentValue);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:292',res1); // 6

    total = new Uint32Array([0, 1, 2, 3]);
    let res2 = total.reduce((accumulator : number, currentValue : number, _ : number, _a : Uint32Array) : number => accumulator + currentValue, 8);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:296',res2); // 14

    // #END
    expect(res1).toEqual(6);
    expect(res2).toEqual(14);
  }

  reduceRight() {
    // #TEST Uint32Array.reduceRight
    let total = new Uint32Array([0, 1, 2, 3]);

    let res1 = total.reduceRight((accumulator : number, currentValue : number, _ : number, _a : Uint32Array) : number => accumulator + currentValue);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:308',res1); // 6

    total = new Uint32Array([0, 1, 2, 3]);
    let res2 = total.reduceRight((accumulator : number, currentValue : number, _ : number, _a : Uint32Array) : number => accumulator + currentValue, 8);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:312',res2); // 14

    // #END
    expect(res1).toEqual(6);
    expect(res2).toEqual(14);
  }

  reverse() {
    // #TEST Uint32Array.reverse
    let uint32 = new Uint32Array([1, 2, 3]);
    uint32.reverse();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:323',uint32.toString()); // "3,2,1"
    // #END
    expect(uint32.toString()).toEqual("3,2,1");
  }


  slice() {
    // #TEST Uint32Array.slice
    let uint32 = new Uint32Array([1, 2, 3]);

    let res1 = uint32.slice(1);
    let res1String = res1.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:335',res1String); // "2,3"

    let res2 = uint32.slice(2);
    let res2String = res2.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:339',res2String); // "3"

    let res3 = uint32.slice(-2);
    let res3String = res3.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:343',res3String); // "2,3"

    let res4 = uint32.slice(0, 1);
    let res4String = res4.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:347',res4String); // "1"

    // #END
    expect(res1String).toEqual("2,3");
    expect(res2String).toEqual("3");
    expect(res3String).toEqual("2,3");
    expect(res4String).toEqual("1");
  }

  sort() {
    // #TEST Uint32Array.sort
    let numbers = new Uint32Array([40, 1, 5]);
    let numbersString = numbers.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:360',numbersString); // "1,5,40"

    numbers.sort((a, b) : number => a - b);
    let sortedString = numbers.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:364',sortedString); // "1,5,40"
    // #END
    expect(numbersString).toEqual("40,1,5");
    expect(sortedString).toEqual("1,5,40");
  }

  subarray() {
    // #TEST Uint32Array.subarray
    let buffer = new ArrayBuffer(16);
    let uint32 = new Uint32Array(buffer);
    uint32.set([1, 2, 3]);
    let uint32String = uint32.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:376',uint32String); // "1,2,3,0"

    let sub = uint32.subarray(0, 4);
    let subString = sub.toString();
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:380',subString); // "1,2,3,0"
    // #END
    expect(uint32String).toEqual("1,2,3,0");
    expect(subString).toEqual("1,2,3,0");
  }



  values() {
    // #TEST Uint32Array.values
    let arr = new Uint32Array([1, 2, 3]);
    let values = arr.values();
    let value = values.next().value;
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:393',value); // 1
    // #END
    expect(value).toEqual(1);
  }
  arrayBufferSlice() {
    // #TEST ArrayBuffer.slice
    let buffer = new ArrayBuffer(16);
    let uint32 = new Uint32Array(buffer);
    uint32[3] = 42;
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:402',uint32.toString()); // "0,0,0,42"

    let res = buffer.slice(8);
    let sliced = new Uint32Array(res);
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:406',sliced[1]); // 42
    // #END
    expect(uint32.toString()).toEqual("0,0,0,42");
    expect(sliced[1]).toEqual(42);
  }


  testSome() {
    // #TEST Uint32Array.some
    const uint32 = new Uint32Array([8, 20, 30, 40, 50]);
    const positives = new Uint32Array([10, 20, 30, 40, 50]);

    let result1 = uint32.some((element : number, index : number, array : Uint32Array) : boolean =>
      element < 10
    );
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:421',result1); // true

    let result2 = positives.some((element : number, index : number, array : Uint32Array) : boolean =>
      element < 0
    );
    __f__('log','at uni_modules/uts-tests/utssdk/TUint32Array.uts:426',result2); // false
    // #END
    expect(result1).toEqual(true);
    expect(result2).toEqual(false);
  }


}