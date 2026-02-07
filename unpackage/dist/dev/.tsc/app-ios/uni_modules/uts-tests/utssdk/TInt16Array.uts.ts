import {
  describe,
  test,
  expect,
  Result
} from './tests.uts'

export class TInt16Array {
  test() {
   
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
    // #TEST Int16Array.from
    var array = Int16Array.from([1, 2, 3], (v : number, _ : number) : number => v + v);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:41',array.toString()); // '2,4,6'
    // #END
    expect(array.toString()).toEqual('2,4,6');
  }
  of() {
    // #TEST Int16Array.of
    var array = Int16Array.of(1, 2, 3)
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:48',array.toString()); // '1,2,3'
    // #END
    expect(array.toString()).toEqual("1,2,3");
  }
  testConstructor() {
    let buffer = new ArrayBuffer(16);
    let int16 = new Int16Array(buffer);
    int16[5] = 42;
    expect(int16.toString()).toEqual("0,0,0,0,0,42,0,0");
  }

  testSet() {
    // #TEST Int16Array.set
    let int16 = new Int16Array(8);
    var array = [1, 2, 3];
    int16.set(array, 1);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:64',int16.toString()); // "0,1,2,3,0,0,0,0"
    // #END
    expect(int16.toString()).toEqual("0,1,2,3,0,0,0,0");
  }

  testCopyWith() {
    // #TEST Int16Array.copyWithin
    let int16 = new Int16Array(8);
    int16.set([1, 2, 3], 1);
    int16.copyWithin(3, 0, 3);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:74',int16.toString()); // "0,1,2,0,1,2,0,0"
    // #END
    expect(int16.toString()).toEqual("0,1,2,0,1,2,0,0");
  }

  testEvery() {
    // #TEST Int16Array.every
    let result = new Int16Array([12, 5, 8, 130, 44]).every((value, _, _a : Int16Array) : boolean => value < 40);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:82',result); // false
    // #END
    expect(result).toEqual(false);
  }

  testFill() {
    // #TEST Int16Array.fill
    let int16_t1 = new Int16Array([1, 2, 3]).fill(4);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:90',int16_t1.toString()); // "4,4,4"

    let int16_t2 = new Int16Array([1, 2, 3]).fill(4, 1);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:93',int16_t2.toString()); // "1,4,4"

    let int16_t3 = new Int16Array([1, 2, 3]).fill(4, 1, 2);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:96',int16_t3.toString()); // "1,4,3"

    let int16_t4 = new Int16Array([1, 2, 3]).fill(4, 1, 1);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:99',int16_t4.toString()); // "1,2,3"

    let int16_t5 = new Int16Array([1, 2, 3]).fill(4, -3, -2);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:102',int16_t5.toString()); // "4,2,3"
    // #END

    expect(int16_t1.toString()).toEqual("4,4,4");
    expect(int16_t2.toString()).toEqual("1,4,4");
    expect(int16_t3.toString()).toEqual("1,4,3");
    expect(int16_t4.toString()).toEqual("1,2,3");
    expect(int16_t5.toString()).toEqual("4,2,3");
  }


  testFilter() {
    // #TEST Int16Array.filter
    let int16 = new Int16Array([12, 5, 8, 44]).filter((value, _, _a : Int16Array) : boolean => value >= 10);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:116',int16.toString()); // "12,44"
    // #END
    expect(int16.toString()).toEqual("12,44");
  }

  find() {
    // #TEST Int16Array.find
    let int16 = new Int16Array([4, 5, 8, 12]);
    let res = int16.find((value, _, _a : Int16Array) : boolean => value > 5);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:125',res); // 8
    // #END
    expect(res).toEqual(8);
  }

  findIndex() {
    // #TEST Int16Array.findIndex
    let int16 = new Int16Array([4, 6, 8, 12]);
    let res = int16.findIndex((value, _, _a : Int16Array) : boolean => value > 100);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:134',res); // -1


    int16 = new Int16Array([4, 6, 7, 120]);
    let res1 = int16.findIndex((value, _, _a : Int16Array) : boolean => value > 100);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:139',res1); // 3
    // #END
    expect(res1).toEqual(3);
    expect(res).toEqual(-1);
  }

  foreach() {
    // #TEST Int16Array.forEach
    new Int16Array([0, 1, 2, 3]).forEach((value, index, _ : Int16Array) => {
      __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:148',`a[${index}] = ${value}`);
    });
    // #END
  }

  iterator() {
    // #TEST Int16Array.entries
    let arr = new Int16Array([10, 20, 30, 40, 50]);
    let entries = arr.entries();




    let firstEntry = entries.next().value![1];

    
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:164',firstEntry); // 10
    // #END
    expect(firstEntry).toEqual(10);
  }

  includes() {
    // #TEST Int16Array.includes
    let int16 = new Int16Array([1, 2, 3]);
    let res = int16.includes(2);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:173',res); // true


    let res1 = int16.includes(4);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:177',res1); // false


    let res2 = int16.includes(3, 3);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:181',res2); // false
    // #END
    expect(res2).toEqual(false);
    expect(res).toEqual(true);
    expect(res1).toEqual(false);
  }

  indexOf() {
    // #TEST Int16Array.indexOf
    let int16 = new Int16Array([2, 5, 9]);
    let res = int16.indexOf(2);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:192',res); // 0


    let res1 = int16.indexOf(7);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:196',res1); // -1


    let res2 = int16.indexOf(9, 2);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:200',res2); // 2


    let res3 = int16.indexOf(2, -1);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:204',res3); // -1


    let res4 = int16.indexOf(2, -3);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:208',res4); // 0
    // #END
    expect(res4).toEqual(0);
    expect(res).toEqual(0);
    expect(res1).toEqual(-1);
    expect(res2).toEqual(2);
    expect(res3).toEqual(-1);
  }

  join() {
    // #TEST Int16Array.join
    let int16 = new Int16Array([1, 2, 3]);
    let res = int16.join();
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:221',res); // "1,2,3"

    let res1 = int16.join(" / ");
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:224',res1); // "1 / 2 / 3"

    let res2 = int16.join("");
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:227',res2); // "123"
    // #END
    expect(res2).toEqual("123");
    expect(res).toEqual("1,2,3");
    expect(res1).toEqual("1 / 2 / 3");
  }

  keys() {
    // #TEST Int16Array.keys
    let arr = new Int16Array([10, 20, 30, 40, 50]);
    let keys = arr.keys();
    let value1 = keys.next().value
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:239',value1); // 0
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:240',keys.next().value); // 1
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:241',keys.next().value); // 2
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:242',keys.next().value); // 3
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:243',keys.next().value); // 4
    // #END
    expect(value1).toEqual(0);
  }

  map() {
    // #TEST Int16Array.map
    let numbers = new Int16Array([1, 4, 9]);
    let doubles = numbers.map((value, _, _a : Int16Array) : number => value * 2);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:252',numbers.toString()); // "1,4,9"
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:253',doubles.toString()); // "2,8,18"
    // #END
    expect(numbers.toString()).toEqual("1,4,9");
    expect(doubles.toString()).toEqual("2,8,18");
  }



  reduce() {
    // #TEST Int16Array.reduce
    let total = new Int16Array([0, 1, 2, 3]);
    let res = total.reduce((accumulator, currentValue, _, _a : Int16Array) : number => accumulator + currentValue);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:265',res); // 6


    total = new Int16Array([0, 1, 2, 3]);
    let res1 = total.reduce((accumulator, currentValue, _, _a : Int16Array) : number => accumulator + currentValue, 8);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:270',res1); // 14
    // #END
    expect(res1).toEqual(14);
    expect(res).toEqual(6);
  }

  reduceRight() {
    // #TEST Int16Array.reduceRight
    let total = new Int16Array([0, 1, 2, 3]);
    let res = total.reduceRight((accumulator, currentValue, _, _a : Int16Array) : number => accumulator + currentValue);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:280',res); // 6


    total = new Int16Array([0, 1, 2, 3]);
    let res1 = total.reduceRight((accumulator, currentValue, _, _a : Int16Array) : number => accumulator + currentValue, 8);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:285',res1); // 14
    // #END
    expect(res1).toEqual(14);
    expect(res).toEqual(6);
  }

  reverse() {
    // #TEST Int16Array.reverse
    let int16 = new Int16Array([1, 2, 3]);
    int16.reverse();
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:295',int16.toString()); // "3,2,1"
    // #END
    expect(int16.toString()).toEqual("3,2,1");
  }

  slice() {
    // #TEST Int16Array.slice
    let int16 = new Int16Array([1, 2, 3]);
    let res = int16.slice(1);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:304',res.toString()); // "2,3"


    let res1 = int16.slice(2);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:308',res1.toString()); // "3"


    let res2 = int16.slice(-2);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:312',res2.toString()); // "2,3"


    let res3 = int16.slice(0, 1);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:316',res3.toString()); // "1"
    // #END
    expect(res3.toString()).toEqual("1");

    expect(res.toString()).toEqual("2,3");

    expect(res1.toString()).toEqual("3");

    expect(res2.toString()).toEqual("2,3");
  }

  sort() {
    // #TEST Int16Array.sort
    let numbers = new Int16Array([40, 1, 5]);
    numbers.sort();
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:331',numbers.toString()); // "1,5,40"
    let res = numbers.toString()


    numbers.sort((a, b) : number => a - b);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:336',numbers.toString()); // "1,5,40"
    // #END
    expect(numbers.toString()).toEqual("1,5,40");

    expect(res).toEqual("1,5,40");
  }

  subarray() {
    // #TEST Int16Array.subarray
    let buffer = new ArrayBuffer(16);
    let int16 = new Int16Array(buffer);
    int16.set([1, 2, 3]);
    let res = int16.toString()
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:349',res); // "1,2,3,0,0,0,0,0"


    let sub = int16.subarray(0, 4);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:353',sub.toString()); // "1,2,3,0"
    // #END
    expect(sub.toString()).toEqual("1,2,3,0");
    expect(res).toEqual("1,2,3,0,0,0,0,0");
  }

  values() {
    // #TEST Int16Array.values
    let arr = new Int16Array([1, 2, 3]);
    let values = arr.values();
    let res = values.next().value
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:364',res); // 1
    // #END
    expect(res).toEqual(1);
  }

  arrayBufferSlice() {
    // #TEST ArrayBuffer.slice with Int16Array
    let buffer = new ArrayBuffer(16);
    let int16 = new Int16Array(buffer);
    int16[4] = 42;
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:374',int16.toString()); // "0,0,0,0,42,0,0,0"

    let res = buffer.slice(8, 12);
    let sliced = new Int16Array(res);
    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:378',sliced[0]); // 42
    // #END
    expect(sliced[0]).toEqual(42);
    expect(int16.toString()).toEqual("0,0,0,0,42,0,0,0");

  }

  testSome() {
    // #TEST Int16Array.some
    const int16 = new Int16Array([-10, 20, -30, 40, -50]);
    const positives = new Int16Array([10, 20, 30, 40, 50]);

    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:390',int16.some((element : number, index : number, array : Int16Array) : boolean => element < 0)); // true

    __f__('log','at uni_modules/uts-tests/utssdk/TInt16Array.uts:392',positives.some((element : number, index : number, array : Int16Array) : boolean => element < 0)); // false
    // #END
    expect(positives.some((element : number, index : number, array : Int16Array) : boolean => element < 0)).toEqual(false);
    expect(int16.some((element : number, index : number, array : Int16Array) : boolean => element < 0)).toEqual(true);

  }


}