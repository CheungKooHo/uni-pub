import { describe, test, expect, Result } from './tests.uts'



export function testArray(): Result {
  return describe("Array", () => {

    test('constructor', () => {
      // 构造器测试
      // #TEST Array.Constructor
      let a1 = [1, 2, 3]
      let a2 = [1, '2', 3]
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:13',a1) //[1, 2, 3]
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:14',a2) // [1, '2', 3]
      // #END
      expect(a1).toEqual([1, 2, 3]);
      expect(a2).toEqual([1, '2', 3]);
      let a3 = new Array(1, 2, 3);

      // swift 中字面量创建数组，仅支持同一类型的元素










    })

    test('equals', () => {
      // 构造器测试
      let a1 = [1, 2, 3]
      let a2 = [1, 2, 3]
      let equalsRet = (a1 == a2)
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:38',equalsRet)




      expect(equalsRet).toEqual(true);



    })

    test('convert-native', () => {
      // #TEST Array.toKotlinList















    })

    test('length', () => {
      // #TEST Array.length
      const arr = ['shoes', 'shirts', 'socks', 'sweaters'];
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:71',arr.length)//4
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:72',arr[1])//'shoes'
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:73',arr[1])//'shirts'
      // #END
      // expect(arr[4]).toEqual(null);
      const numbers: number[] = [1, 2, 3, 4, 5];
      if (numbers.length > 3) {
        numbers.length = 3;
      }
      expect(numbers.length).toEqual(3);
      expect(numbers).toEqual([1, 2, 3]);
      expect([].length).toEqual(0);

      // 1. web: 最大长度 2^32-1
      // 超出边界报错: RangeError: Invalid array length
      // 2. kotlin: 最大长度 2^31-1
      // 超出边界报错: Error: targetMethod error::java.lang.OutOfMemoryError: Failed to allocate a 420546432 byte allocation with 6291456 free bytes and 300MB until OOM, target footprint 295113520, growth limit 603979776
      // 3. swift: 最大长度和内存有关
      // 超出边界没有返回信息
    })
    test("concat", () => {
      // #TEST Array.concat,Array.concat_1
      let ret = ['a', 'b', 'c'].concat(['d', 'e', 'f'])
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:94',ret) //["a", "b", "c", "d", "e", "f"]
      let ret1 = [1, 2, 3].concat([4, 5, 6])
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:96',ret1)//[1, 2, 3, 4, 5, 6]
      let ret2 = [''].concat([''])//
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:98',ret2)//["", ""]

      const num1 = [1, 2, 3];
      const num2 = [4, 5, 6];
      const num3 = [7, 8, 9];
      const numbers = num1.concat(num2, num3);
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:104',numbers)//[1, 2, 3, 4, 5, 6, 7, 8, 9]
      // #END

      expect(numbers).toEqual([1, 2, 3, 4, 5, 6, 7, 8, 9]);
      expect(ret).toEqual(["a", "b", "c", "d", "e", "f"]);
      expect(ret1).toEqual([1, 2, 3, 4, 5, 6]);
      expect(ret2).toEqual(["", ""]);

    })
    test("copyWithin", () => {
      // #TEST Array.copyWithin
      const arr = ['a', 'b', 'c', 'd', 'e'];
      let ret1 = arr.copyWithin(0, 3, 4)
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:117',ret1)//["d", "b", "c", "d", "e"]
      // #END
      expect(ret1).toEqual(["d", "b", "c", "d", "e"]);
      expect(arr.copyWithin(1, 3)).toEqual(["d", "d", "e", "d", "e"]);
      const arr2 = [1, 2, 3, 4, 5];
      expect(arr2.copyWithin(-2)).toEqual([1, 2, 3, 1, 2]);
      expect(arr2.copyWithin(-2, -3, -1)).toEqual([1, 2, 3, 3, 1]);
    })
    test("every", () => {
      // #TEST Array.every,Array.every_1,Array.every_2,Array.every_3
      const isBelowThreshold = (currentValue: number): boolean => currentValue < 40;
      const array1: number[] = [1, 30, 39, 29, 10, 13];
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:129',array1.every(isBelowThreshold));// true

      const array2: number[] = [1, 30, 39, 29, 10, 13, 41];
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:132',array2.every(isBelowThreshold));// false

      const array3: number[] = [1, 2, 3];
      array3.every((element: number, index: number, array: number[]): boolean => {
        __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:136',array[index])//1=>2->3
        return true;
      })

      // #END
      array3.every((element: number, index: number, array: number[]): boolean => {
        expect(array[index]).toEqual(element);
        return true;
      })
      expect(array1.every(isBelowThreshold)).toEqual(true);
      expect(array2.every(isBelowThreshold)).toEqual(false);
    })
    test("fill", () => {
      // #TEST Array.fill
      const array1: number[] = [1, 2, 3, 4];
      let ret1 = array1.fill(0, 2, 4)
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:152',ret1); //[1, 2, 0, 0]
      // #END
      expect(ret1).toEqual([1, 2, 0, 0]);
      expect(array1.fill(5, 1)).toEqual([1, 5, 5, 5]);
      expect(array1.fill(6)).toEqual([6, 6, 6, 6]);
      const array2: number[] = [1, 2, 3]
      expect(array2.fill(4)).toEqual([4, 4, 4]);
      const array3: number[] = [0, 0]
      expect(array3.fill(1, null)).toEqual([1, 1]);
      expect(array3.fill(1, 0, 1.5)).toEqual([1, 1]);
    })
    test("filter", () => {
      // #TEST Array.filter,Array.filter_1,Array.filter_2,Array.filter_3
      const words: string[] = ['spray', 'limit', 'elite', 'exuberant', 'destruction', 'present'];
      const result = words.filter((word: string): boolean => word.length > 6);
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:167',result);// ["exuberant", "destruction", "present"]

      const array1: number[] = [-3, -2, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13];
      const isPrime = array1.filter((num: number): boolean => {
        for (let i = 2; num > i; i++) {
          // swift里，基础类型暂不支持!==,===对比
          if (num % i == 0) {
            return false;
          }
        }
        return num > 1;
      })
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:179',isPrime)//[2, 3, 5, 7, 11, 13]

      const array2: number[] = [1, 2, 3];
      array2.filter((element: number, index: number, array: number[]): boolean => {
        __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:183',array[index])//1=>2=>3
        return true;
      })
      // #END
      array2.filter((element: number, index: number, array: number[]): boolean => {
        expect(array[index]).toEqual(element);
        return true;
      })
      expect(result).toEqual(["exuberant", "destruction", "present"]);
      expect(isPrime).toEqual([2, 3, 5, 7, 11, 13]);
    })
    test("find", () => {
      // #TEST Array.find_2
      const array1: number[] = [5, 12, 8, 130, 44];
      const found1 = array1.find((element: number): boolean => element > 10);
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:198',found1) //12
      // #END
      expect(found1).toEqual(12);
      // #TEST Array.find_1
      const array3: number[] = [5, 12, 8, 130, 44];
      const found2 = array3.find((element: number, index: number): boolean => element < 5);
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:204',found2) // null
      // #END
      expect(found2).toEqual(null);
      // #TEST Array.find
      let array2: number[] = [1, 2, 3];
      array2.find((element: number, index: number, array: number[]): boolean => {
        __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:210',array[index]) //1=>2=>3
        return true;
      })
      // #END
      array2 = [1, 2, 3];
      array2.find((element: number, index: number, array: number[]): boolean => {
        expect(array[index]).toEqual(element);
        return true;
      })
    })
    test("findIndex", () => {
      // #TEST Array.findIndex_1,Array.findIndex_2,Array.findIndex
      const array1: number[] = [5, 12, 8, 130, 44];
      let isLargeNumber = (element: number, index: number): boolean => element > 13;
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:224',isLargeNumber)//3

      const array2: number[] = [10, 11, 12];
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:227',array2.findIndex(isLargeNumber))//3

      const array3: number[] = [1, 2, 3];
      array3.findIndex((element: number, index: number, array: number[]): boolean => {
        __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:231',array[index]) //1=>2=>3
        return true;
      })
      // #END
      expect(array2.findIndex(isLargeNumber)).toEqual(-1);
      expect(array1.findIndex(isLargeNumber)).toEqual(3);
      array3.findIndex((element: number, index: number, array: number[]): boolean => {
        expect(array[index]).toEqual(element);
        return true;
      })
    })
    test("flat", () => {
      const arr1: any[] = [0, 1, 2, [3, 4]];
      expect(arr1.flat()).toEqual([0, 1, 2, 3, 4]);
      const arr2: any[] = [0, 1, 2, [[[3, 4]]]];
      expect(arr2.flat(2)).toEqual([0, 1, 2, [3, 4]]);
      const arr3: any[] = [1, 2, [3, 4, [5, 6]]];
      expect(arr3.flat(2)).toEqual([1, 2, 3, 4, 5, 6]);
    })
    test("forEach", () => {
      // #TEST Array.forEach,Array.forEach_1,Array.forEach_2
      const array1: string[] = ['a', 'b', 'c'];
      array1.forEach(element => {__f__('log','at uni_modules/uts-tests/utssdk/Array.uts:253',element)});
      // expected output: "a"
      // expected output: "b"
      // expected output: "c"
      const items: string[] = ['item1', 'item2', 'item3'];
      const copyItems: string[] = [];
      items.forEach((item: string) => {
        copyItems.push(item);
      });
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:262',copyItems)//['item1', 'item2', 'item3']
      // #END
      array1.forEach((element: string, index: number) => {
        expect(array1[index]).toEqual(element)
      });
      expect(copyItems).toEqual(items)
    })
    test("includes", () => {
      // #TEST Array.includes
      const array1: number[] = [1, 2, 3];
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:272',array1.includes(2))//true
      // #END
      expect(array1.includes(2)).toEqual(true);
      const pets: string[] = ['cat', 'dog', 'bat'];
      expect(pets.includes('cat')).toEqual(true);
      expect(pets.includes('at')).toEqual(false);
      const array2: string[] = ['a', 'b', 'c'];
      expect(array2.includes('c', 3)).toEqual(false);
      expect(array2.includes('c', 100)).toEqual(false);

      type P = {
        x: number
        y: number
      }








      const s = JSON.parse<P[]>(JSON.stringify([{ x: 0, y: 0 }])!) as P[]
      s[0].x += 0;
      const clearList = s.map((v: P, index: number, _a): number => v.x)
      expect(clearList.includes(0)).toEqual(true);


    })

    test("of-1", () => {
      let a1 = Array.of<any>('foo', 2, 'bar', true)
      let a2 = Array.of<any>()
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:305',a1, a2)
      type User = {
        id: number
        name: string
      }
      let u1 = {
        id: 1001,
        name: "张三"
      } as User
      let a3 = Array.of<any>("aaa", false, u1)
      expect(a1).toEqual(["foo", 2, "bar", true]);
      expect(a2).toEqual([]);




    })

    test("from", () => {
























      let s1 = new Set<string>()
      s1.add("张三")
      s1.add("李四")
      let a4 = Array.from<string>(s1)
      expect(a4).toEqual(["张三", "李四"]);





























    })

    test("fromAsync", () => {























































    })

    test("indexOf", () => {

      let raw = {}
      let arr = new Array<UTSJSONObject>()
      arr.push({});
      arr.push({});
      arr.push(raw);
      expect(arr.indexOf(raw)).toEqual(2);

      // #TEST Array.indexOf
      const beasts: string[] = ['ant', 'bison', 'camel', 'duck', 'bison'];

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:454',beasts.indexOf('bison')); //  1


      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:457',beasts.indexOf('bison', 2));// 2

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:459',beasts.indexOf('giraffe'));// -1
      // #END

      expect(beasts.indexOf('bison')).toEqual(1);
      expect(beasts.indexOf('bison', 2)).toEqual(4);
      expect(beasts.indexOf('giraffe')).toEqual(-1);

      const indices: number[] = [];
      const array: string[] = ['a', 'b', 'a', 'c', 'a', 'd'];
      const element = 'a';
      let idx = array.indexOf(element);
      // swift里，基础类型暂不支持!==,===对比
      while (idx != -1) {
        indices.push(idx);
        idx = array.indexOf(element, idx + 1);
      }
      expect(indices).toEqual([0, 2, 4]);
    })
    test("join", () => {
      // #TEST Array.join
      const elements: string[] = ['Fire', 'Air', 'Water'];
      let ret1 = elements.join()//Fire,Air,Water
      let ret2 = elements.join('') //FireAirWater
      let ret3 = elements.join('-')//Fire-Air-Water
      expect(ret1).toEqual("Fire,Air,Water");
      expect(ret2).toEqual("FireAirWater");
      expect(ret3).toEqual("Fire-Air-Water");
      // #END
    })
    test("lastIndexOf", () => {

      let raw = {}
      let arr = new Array<UTSJSONObject>()
      arr.push({});
      arr.push({});
      arr.push(raw);
      expect(arr.lastIndexOf(raw)).toEqual(2);

      // #TEST Array.lastIndexOf
      const animals: string[] = ['Dodo', 'Tiger', 'Penguin', 'Dodo'];
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:499',animals.lastIndexOf('Dodo'));//3
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:500',animals.lastIndexOf('Tiger'));//1
      // #END

      expect(animals.lastIndexOf('Dodo')).toEqual(3);
      expect(animals.lastIndexOf('Tiger')).toEqual(1);
      const array: number[] = [2, 5, 9, 2];
      let index = array.lastIndexOf(2);
      expect(index).toEqual(3);
      index = array.lastIndexOf(7);
      expect(index).toEqual(-1);
      index = array.lastIndexOf(2, 3);
      expect(index).toEqual(3);
      index = array.lastIndexOf(2, 2);
      expect(index).toEqual(0);




    })
    test("map", () => {
      // #TEST Array.map,Array.map_1,Array.map_2
      const array1: number[] = [1, 4, 9, 16];
      const map1 = array1.map((x: number): number => x * 2);
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:523',map1);
      // expected output: Array [2, 8, 18, 32]
      const numbers: number[] = [1, 4, 9];
      const roots = numbers.map((num: number): number => num + 1);


      const array2: number[] = [1, 2, 3];
      array2.map((element: number, index: number, array: number[]) => {
        __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:531',array[index]) //1=>2=>3
      })
      // #END
      array2.map((element: number, index: number, array: number[]) => {
        expect(array[index]).toEqual(element);
      })
      expect(map1).toEqual([2, 8, 18, 32]);
      expect(numbers).toEqual([1, 4, 9]);
      expect(roots).toEqual([2, 5, 10]);
    })
    test("pop", () => {
      // #TEST Array.pop
      const plants: string[] = ['broccoli', 'cauliflower', 'cabbage', 'kale', 'tomato'];
      let ret1 = plants.pop()
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:545',ret1)//"tomato"
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:546',plants)//["broccoli", "cauliflower", "cabbage", "kale"]
      // #END
      expect(ret1).toEqual("tomato");
      expect(plants).toEqual(["broccoli", "cauliflower", "cabbage", "kale"]);
      plants.pop();
      expect(plants).toEqual(["broccoli", "cauliflower", "cabbage"]);

    })
    test("push", () => {
      // #TEST Array.push
      const animals: string[] = ['pigs', 'goats', 'sheep'];
      const count = animals.push('cows');
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:558',count)//4
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:559',animals) //['pigs', 'goats', 'sheep', 'cows']
      // #END
      expect(count).toEqual(4);
      expect(animals).toEqual(['pigs', 'goats', 'sheep', 'cows']);
      animals.push('chickens', 'cats', 'dogs');
      expect(animals).toEqual(["pigs", "goats", "sheep", "cows", "chickens", "cats", "dogs"]);

    })
    test("reduce", () => {
      // #TEST Array.reduce,Array.reduce_1,Array.reduce_2,Array.reduce_3,Array.reduce_4,Array.reduce_5
      const array1: number[] = [1, 2, 3, 4];
      const initialValue: number = 0;
      const sumWithInitial = array1.reduce(
        (previousValue: number, currentValue: number): number => previousValue + currentValue,
        initialValue
      );
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:575',sumWithInitial)//10
      // #END
      expect(sumWithInitial).toEqual(10);
    })
    test("shift", () => {
      // #TEST Array.shift
      const array1 = [1, 2, 3];

      const firstElement = array1.shift();

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:585',array1); // [2, 3]

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:587',firstElement); //1
      // #END
      expect(firstElement).toEqual(1);
      expect(array1).toEqual([2, 3]);
    })
    test("slice", () => {
      // #TEST Array.slice
      const animals = ['ant', 'bison', 'camel', 'duck', 'elephant'];

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:596',animals.slice(2));
      //  ["camel", "duck", "elephant"]

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:599',animals.slice(2, 4));
      //["camel", "duck"]

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:602',animals.slice(1, 5));
      //  ["bison", "camel", "duck", "elephant"]

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:605',animals.slice(-2));
      // ["duck", "elephant"]

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:608',animals.slice(2, -1));
      // ["camel", "duck"]

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:611',animals.slice());
      //["ant", "bison", "camel", "duck", "elephant"]
      // #END
      expect(animals.slice(2)).toEqual(["camel", "duck", "elephant"]);
      expect(animals.slice(2, 4)).toEqual(["camel", "duck"]);
      expect(animals.slice(1, 5)).toEqual(["bison", "camel", "duck", "elephant"]);
      expect(animals.slice(-2)).toEqual(["duck", "elephant"]);
      expect(animals.slice(2, -1)).toEqual(["camel", "duck"]);
      expect(animals.slice()).toEqual(["ant", "bison", "camel", "duck", "elephant"]);
    })
    test("some", () => {
      // #TEST Array.some
      const array: number[] = [1, 2, 3, 4, 5];
      const even = (element: number): boolean => element % 2 == 0;
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:625',array.some(even));//true
      // #END

      expect(array.some(even)).toEqual(true);
      const isBiggerThan10 = (element: number): boolean => element > 10;
      expect([2, 5, 8, 1, 4].some(isBiggerThan10)).toEqual(false);
      expect([12, 5, 8, 1, 4].some(isBiggerThan10)).toEqual(true);
    })
    test("splice", () => {
      // #TEST Array.splice
      const months: string[] = ['Jan', 'March', 'April', 'June'];
      months.splice(1, 0, 'Feb');
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:637',months)//["Jan", "Feb", "March", "April", "June"]
      // #END

      expect(months).toEqual(["Jan", "Feb", "March", "April", "June"]);
      months.splice(4, 1, 'May');
      expect(months).toEqual(["Jan", "Feb", "March", "April", "May"]);
    })
    test('sort', () => {
      // #TEST Array.sort
      const months = ['March', 'Jan', 'Feb', 'Dec'];
      months.sort();
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:648',months)//["Dec", "Feb", "Jan", "March"]
      // #END
      expect(months).toEqual(["Dec", "Feb", "Jan", "March"]);

      const array1 = [1, 30, 4, 21, 100000];
      array1.sort();
      expect(array1).toEqual([1, 100000, 21, 30, 4]);

      const array2 = [5, 1, 4, 2, 3];
      array2.sort((a, b): number => a - b);
      expect(array2).toEqual([1, 2, 3, 4, 5]);

      // const array3 = [5, "banana", 4, "apple", 3, "cherry", 2, "date", 1];
      // array3.sort();
      // expect(array3).toEqual([1, 2, 3, 4, 5, "apple", "banana", "cherry", "date"]);

      const array4 = [
        { name: "John", age: 24 },
        { name: "Sarah", age: 19 },
        { name: "Bob", age: 27 },
        { name: "Alice", age: 21 }
      ];
      // 先强转类型，解决编译报错
      array4.sort((a, b): number => (a['age'] as number) - (b['age'] as number));






      const arr = array4.map((value: UTSJSONObject): number => { return value["age"] as number })
      expect(arr).toEqual([19, 21, 24, 27])





    })
    test("unshift", () => {
      // #TEST Array.unshift
      const array1 = [1, 2, 3];
      let ret1 = array1.unshift(4, 5)
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:690',ret1);
      //  5

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:693',array1);
      // [4, 5, 1, 2, 3]
      // #END
      expect(ret1).toEqual(5);
      expect(array1).toEqual([4, 5, 1, 2, 3]);
    })
    test("toString", () => {
      // #TEST Array.toString
      const array1: number[] = [1, 2, 3];
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:702',array1.toString()) //"1,2,3"
      // #END
      expect(array1.toString()).toEqual("1,2,3");
      const array2 = new Array<string>()
      array2.push("a")
      array2.push("b")
      array2.push("c")
      expect(array2.toString()).toEqual("a,b,c");
    })
    test('reverse', () => {
      // const array1: string[] = ['one', 'two', 'three'];
      // const reversed1: string[] = array1.reverse();
      // expect(reversed1).toEqual(["three", "two", "one"]);
      // expect(array1).toEqual(["three", "·two", "one"]);

      // const array2 = [1, 2, 3, 4, 5];
      // const reversed2 = array2.reverse();
      // expect(reversed2).toEqual([5, 4, 3, 2, 1]);
      // expect(array2).toEqual([5, 4, 3, 2, 1]);
    })
    test("reduceRight", () => {
      // #TEST Array.reduceRight,Array.reduceRight_1,Array.reduceRight_2,Array.reduceRight_3,Array.reduceRight_4,Array.reduceRight_5,Array.reduceRight_6
      const array1: number[][] = [[0, 1], [2, 3], [4, 5]];
      const result1 = array1.reduceRight((accumulator: number[], currentValue: number[]): number[] => accumulator.concat(currentValue));
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:726',result1) //[4, 5, 2, 3, 0, 1]


      const array2: number[] = [1, 2, 3, 4];
      let result2 = array2.reduceRight((acc: number, cur: number, index: number, array: number[]): number => {
        return acc + cur;
      });

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:734',result2) //10


      const result3 = array2.reduceRight((acc: number, cur: number): number => acc + cur, 5);
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:738',result3) //15
      // #END

      expect(result3).toEqual(15);
      expect(result1).toEqual([4, 5, 2, 3, 0, 1]);
      result2 = array2.reduceRight((acc: number, cur: number, index: number, array: number[]): number => {
        expect(array[index]).toEqual(cur);
        return acc + cur;
      });
      expect(result2).toEqual(10);
    })
    test("flatMap", () => {
      const arr: number[] = [1, 2, 3];
      const result = arr.flatMap((x: number): number[] => [x, x * 2]);
      expect(result).toEqual([1, 2, 2, 4, 3, 6]);

      const arr1: number[] = [1, 2, 3, 4];
      const result1 = arr1.flatMap((num: number, index: number, array: number[]): number[] => {
        expect(array[index]).toEqual(num);
        if (num % 2 == 0) {
          return [num * 2];
        }
        return [];
      });
      expect(result1).toEqual([4, 8]);
    })
    test("entries", () => {
      // const array1 = ['a', 'b', 'c'];
      // const iterator1 = array1.entries();
      // expect(iterator1.next().value).toEqual([0, "a"]);
      // expect(iterator1.next().value).toEqual([1, "b"]);
      // expect(iterator1.next().value).toEqual([2, "c"]);
      // expect(iterator1.next().done).toEqual(true);

      // const array2: any[] = [1, 2, 'hello', true, { name: 'john', age: 30 }, [4, 5]];
      // let count = 0;
      // for (const [index, element] of array2.entries()) {
      //     count++;
      //     expect(element).toEqual(array2[index]);
      // }
      // expect(count).toEqual(array2.length);
    })
    test("keys", () => {
      // const array1 = ['a', 'b', 'c'];
      // const iterator1 = array1.keys();
      // expect(iterator1.next().value).toEqual(0);
      // expect(iterator1.next().value).toEqual(1);
      // expect(iterator1.next().value).toEqual(2);
      // expect(iterator1.next().done).toEqual(true);
    })
    test("isArray", () => {
      // #TEST Array.isArray

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:791',Array.isArray([1, 3, 5]));
      // Expected output: true

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:794',Array.isArray('[]'));
      // Expected output: false

      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:797',Array.isArray(new Array(5)));
      // Expected output: true



      // Expected output: false
      // #END
    })
    //示例
    test("sample", () => {
      // #TEST Array.sampleCreate
      const fruits = ['Apple', 'Banana']
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:809',fruits.length)
      // #END

      // #TEST Array.sampleVisit
      const first = fruits[0]
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:814',first)     // Apple

      const last = fruits[fruits.length - 1]
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:817',last) // Banana
      // #END

      // #TEST Array.sampleForEach
      fruits.forEach(function (item, index: number, array) {
        __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:822',item, index)
      })
      // Apple 0
      // Banana 1
      // #END

      // #TEST Array.sampleAdd
      let newLength = fruits.push('Orange')
      // ["Apple", "Banana", "Orange"]
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:831',newLength)//3
      // #END

      // #TEST Array.samplePop
      const lastE = fruits.pop() // remove Orange (from the end)
      // ["Apple", "Banana"]
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:837',lastE)
      // #END

      // #TEST Array.sampleShift
      const firstE = fruits.shift() // remove Apple from the front
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:842',firstE) // ["Banana"]
      // #END

      // #TEST Array.sampleUnshift
      newLength = fruits.unshift('Strawberry') // add to the front
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:847',newLength) // 2
      // ["Strawberry", "Banana"]
      // #END

      // #TEST Array.sampleIndexOf
      fruits.push('Mango')
      // ["Strawberry", "Banana", "Mango"]
      let pos = fruits.indexOf('Banana')
      // 1
      // #END

      // #TEST Array.sampleSplice
      const removedItem = fruits.splice(pos, 1) // this is how to remove an item
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:860',removedItem) // ["Banana"]

      // #END

      // #TEST Array.sampleSpliceMul
      const vegetables = ['Cabbage', 'Turnip', 'Radish', 'Carrot']
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:866',vegetables)
      // ["Cabbage", "Turnip", "Radish", "Carrot"]
      pos = 1
      const n = 2
      const removedItems = vegetables.splice(pos, n)
      // this is how to remove items, n defines the number of items to be removed,
      // starting at the index position specified by pos and progressing toward the end of array.
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:873',vegetables)
      // ["Cabbage", "Carrot"] (the original array is changed)
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:875',removedItems)
      // ["Turnip", "Radish"]
      // #END

      // #TEST Array.sampleSpliceCopy
      const shallowCopy = fruits.slice() // this is how to make a copy
      __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:881',shallowCopy) // ["Strawberry", "Mango"]
      // #END

      // #TEST Array.sampleForEachCallback
      let array = ['a', 'b', 'c'];
      array.forEach(element => {
        __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:887',element)
        // array.pop() // 此行为在 Android 平台会造成闪退，在 iOS 平台会输出 'a', 'b', 'c', 而 JS 会输出 'a', 'b'
      });

      // 如果想让上述行为正常运行，可以用 while 循环实现：

      array = ['a', 'b', 'c'];
      let index = 0;
      while (index < array.length) {
        __f__('log','at uni_modules/uts-tests/utssdk/Array.uts:896',array[index]);
        array.pop();
        index += 1;
      }
      // #END

      // #TEST Array.sampleSort











      // #END

      // #TEST Array.sampleFill
      let b = new Array<Number>()
      for (let i = 0; i < 20; i++) {
        b.push(0)
      }
      // #END

      // #TEST Array.sampleFillError




      // #END

    })

  })
}
