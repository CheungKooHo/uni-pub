import { describe, test, expect, expectNumber, Result } from './tests.uts'
import { mockData } from './data.uts'


type UserData = {
  SSID: string;
  BSSID: number;
}

type User = {
  NAME: string;
  AGE: number;
  DATA: any;
}

@UTSAndroid.Suppress("ASSIGNED_BUT_NEVER_ACCESSED_VARIABLE", "UNUSED_VALUE", "VARIABLE_WITH_REDUNDANT_INITIALIZER", "UNUSED_VARIABLE")
export function testUTSJSONObject(): Result {
  return describe("utsjsonobject", () => {

    test('keys', () => {
      // #TEST UTSJSONObject.keys
      let obj = {
        name: "zhangsan",
        age: 11
      }

      let ret1 = UTSJSONObject.keys(obj).length
      __f__('log','at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:28',ret1) //2
      // #END

      expect(ret1).toEqual(2);
      expect(UTSJSONObject.keys(mockData).length).toEqual(2);

    })

    test('toJSONObject', () => {


















































































































    })

    test('assign-notype', () => {








































    })

    test('get-no-exist-value', () => {
      let test = {
        qq: [11, 22]
      }
      expect(test.getNumber("qq[2]")).toEqual(null);
      expect(test.getNumber("qq[2]", 999)).toEqual(999);
    })
    test('setvalue-after-get', () => {
      // #TEST UTSJSONObject.getJSON,UTSJSONObject.getArray
      let obj = {
        "cars": [
          {
            name: "car1",
            value: 100
          }
        ]
      }

      let cars: Array<UTSJSONObject> | null = obj.getArray<UTSJSONObject>("cars")
      cars![0].set("value", 20)
      let firstCar = obj.getJSON("cars[0]")
      __f__('log','at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:217',firstCar!['value'])//20
      // #END
      expect(firstCar!['value']).toEqual(20);
    })


    test('get-speed', () => {
















    })

    test('assign-withtype', () => {
      type User = {
        a: number
        b: number
      }
      const target = { a: 1, b: 2 };
      const source = { b: 4, c: 5 };
      const returnedTarget = UTSJSONObject.assign<User>(target, source);

      expect(returnedTarget!.a).toEqual(1);
      __f__('log','at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:252',returnedTarget)
    })
    test('getArray_1', () => {
      // #TEST UTSJSONObject.getArray_1
      //这个方法用来获取指定元素类型的数组
      let obj = JSON.parseObject('{"name":"tom","tag":["student","user"]}')





      // 这里得到是 Array<*>
      let noGenericArray = obj!.getArray("tag")

      __f__('log','at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:266',noGenericArray)

      // 这里得到是 Array<string>
      let genericArray = obj!.getArray<string>("tag")
      __f__('log','at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:270',genericArray)
      // #END
    })


    test('sample', () => {
      // #TEST UTSJSONObject.sample_create,UTSJSONObject.get,UTSJSONObject.set
      const person: UTSJSONObject = {
        name: 'Tom',
        printName: () => {
          // ...
        }
      }
      //返回指定键对应的值，如果对象中不存在此键则返回 null。
      let name: string = person["name"] as string
      //get 方法可以简化为使用下标运算符 `[]` 访问
      name = person['name'] as string
      //增加或更新指定键对应的值。
      person.set('name', 'Tom1')
      //set 方法可以简化为使用下标运算符 `[]` 赋值
      person['name'] = 'Tom2'
      // #END

      // #TEST UTSJSONObject.sample_create1

      // 写法1 推荐
      let person1: UTSJSONObject = JSON.parseObject('{"name":"Tom"}')!

      // 写法2 推荐
      const person2: UTSJSONObject = JSON.parse<UTSJSONObject>('{"name":"Tom"}')!


      // 写法3  如果 as 转换的实际类型不匹配 会导致 crash，建议先通过 `instanceof` 判断类型再进行as转换。
      const parseRet3 = JSON.parse('{"name":"Tom"}')
      if (parseRet3 instanceof UTSJSONObject) {
        const person = parseRet3 as UTSJSONObject
      }

      // #END
      // #TEST UTSJSONObject.toMap
      person1 = JSON.parseObject('{"name":"Tom"}')!
      person1.toMap().forEach((value: any | null, key: string) => {
        __f__('log','at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:312',key)
        __f__('log','at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:313',value)
      })
      // #END


      // #TEST UTSJSONObject.convert
      type User = {
        name: string,
        age: number
      }
      let jsonObj = {
        name: "张三",
        age: 12
      }
      // UTSJSONObject => 自定义type
      let userA = JSON.parse<User>(JSON.stringify(jsonObj)!)
      __f__('log','at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:329',userA!.name)
      // 自定义type => UTSJSONObject
      let utsJsonA = JSON.parseObject(JSON.stringify(userA)!)
      __f__('log','at uni_modules/uts-tests/utssdk/UTSJSONObject.uts:332',utsJsonA)
      // #END

    })

    test('useless-as', () => {
      const obj = {
        a: { b: { c: 'c' } }
      };
      ((obj["a"] as UTSJSONObject)["b"] as UTSJSONObject)["c"] = "c1"
      expect(obj.getString("a.b.c")).toEqual('c1')

    })

    test('property-access', () => {
      const obj = {
        a: { b: { c: 'c' } }
      }
      expect(((obj.a as UTSJSONObject).b as UTSJSONObject).c).toEqual('c');
      ((obj.a as UTSJSONObject).b as UTSJSONObject).c = 'c1';
      expect(((obj.a as UTSJSONObject).b as UTSJSONObject).c).toEqual('c1');
    })

    test('issue-16094', () => {
      const a = {
        nullish: null
      }
      const res = a.getString('nullish', 'default')
      expect(res).toEqual('default')
    })
    
    test('issue-16690', () => {
      expect(new TestA("id", "name").test()).toEqual({
        id: "id",
        item: {
          id: "id",
          name: "name"
        }
      } as UTSJSONObject)
    })
    
    test('issue-19443', () => {
      let u1 = {
        "name":"zhangsan",
      }
      u1['.'] = 321
      u1['a.b'] = 123
      expect(u1["a.b"]).toEqual(123)
      expect(u1["."]).toEqual(321)
      expect(u1["name"]).toEqual("zhangsan")
    })
  })
}
export class TestA {
  id : string;
  name : string;
  constructor(id : string, name : string) {
    this.id = id;
    this.name = name;
  }
  test() : UTSJSONObject {
    const obj : UTSJSONObject = {
      id: this.id,
      item: { id: this.id, name: this.name },
    };
    return obj;
  }
}