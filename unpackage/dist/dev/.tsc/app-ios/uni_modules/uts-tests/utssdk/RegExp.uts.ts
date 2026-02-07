import { describe, test, expect, Result } from './tests.uts'





















































































































































































































































































































































































































































































































































































export function testRegExp(): Result {
  return describe("RegExp", () => {
    test("constructor", () => {














    })

    test("dotAll", () => {
      // #TEST RegExp.dotAll
      const regex1 = new RegExp('foo', 's');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:589',regex1.dotAll);
      // expected output: true

      const regex2 = new RegExp('bar');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:593',regex2.dotAll);
      // expected output: false
      // #END
      expect(regex1.dotAll).toEqual(true);
      expect(regex2.dotAll).toEqual(false);
    });

    test("flags", () => {
      // #TEST RegExp.flags
      const regex1 = new RegExp('foo', 'ig');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:603',regex1.flags);
      // expected output: "gi"

      const regex2 = new RegExp('bar', 'myu');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:607',regex2.flags);
      // expected output: "muy"

      const regex3 = new RegExp('bar');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:611',regex3.flags);
      // expected output: ""
      // #END
      expect(regex1.flags).toEqual("gi");
      expect(regex2.flags).toEqual("muy");
      expect(regex3.flags).toEqual("");
    });

    test("global", () => {
      // #TEST RegExp.global
      const regex1 = new RegExp('foo', 'g');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:622',regex1.global);
      // expected output: true

      const regex2 = new RegExp('bar');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:626',regex2.global);
      // expected output: false
      // #END
      expect(regex1.global).toEqual(true);
      expect(regex2.global).toEqual(false);
    });


    test("hasIndices", () => {
      // #TEST RegExp.hasIndices
      const regex1 = new RegExp('foo', 'd');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:637',regex1.hasIndices);
      // expected output: true

      const regex2 = new RegExp('bar');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:641',regex2.hasIndices);
      // expected output: false
      // #END
      expect(regex1.hasIndices).toEqual(true);
      expect(regex2.hasIndices).toEqual(false);
    });


    test("ignoreCase", () => {
      // #TEST RegExp.ignoreCase
      const regex1 = new RegExp('foo', 'i');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:652',regex1.ignoreCase);
      // expected output: true

      const regex2 = new RegExp('bar');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:656',regex2.ignoreCase);
      // expected output: false
      // #END
      expect(regex1.ignoreCase).toEqual(true);
      expect(regex2.ignoreCase).toEqual(false);
    });

    test("RegExpExecArray", () => {







    })
    test("lastIndex", () => {
      // #TEST RegExp.lastIndex
      const regex = /ab/g;
      const str = 'ab ab ab';

      const result1 = regex.exec(str)!;
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:678',result1.index);
      const ret1 = regex.lastIndex
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:680',ret1);
      // expected output: 
      // result1.index: 0
      // regex.lastIndex: 2

      const result2 = regex.exec(str)!;
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:686',result2.index);
      let ret2 = regex.lastIndex
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:688',ret2);
      // expected output: 
      // result2.index: 3
      // regex.lastIndex: 5

      const result3 = regex.exec(str)!;
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:694',result3.index);
      let ret3 = regex.lastIndex
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:696',ret3);
      // expected output: 
      // result3.index: 6
      // regex.lastIndex: 8

      // #END
      expect(result1.index).toEqual(0);
      expect(ret1).toEqual(2);

      expect(result2.index).toEqual(3);
      expect(ret2).toEqual(5);

      expect(result3.index).toEqual(6);
      expect(ret3).toEqual(8);
    });

    test("multiline", () => {
      // #TEST RegExp.multiline
      const regex1 = new RegExp('foo', 'm');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:715',regex1.multiline);
      // expected output: true

      const regex2 = new RegExp('bar');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:719',regex2.multiline);
      // expected output: false
      // #END

      expect(regex1.multiline).toEqual(true);
      expect(regex2.multiline).toEqual(false);
    });

    test("source", () => {
      // #TEST RegExp.source
      const regex1 = new RegExp('foo', 'ig');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:730',regex1.source);
      // expected output: "foo"

      const regex2 = new RegExp('bar');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:734',regex2.source);
      // expected output: "bar"

      const regex3 = /\w+/gi;
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:738',regex3.source);
      // expected output: "\\w+"

      const regex4 = new RegExp('\\d+', 'ig');
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:742',regex4.source);
      // expected output: "\\d+"
      // #END

      expect(regex1.source).toEqual("foo");
      expect(regex2.source).toEqual("bar");
      expect(regex3.source).toEqual("\\w+");
      expect(regex4.source).toEqual("\\d+");
    });

    test("sticky", () => {
      // #TEST RegExp.sticky
      const str1 = 'table football';
      const regex1 = new RegExp('foo', 'y');
      regex1.lastIndex = 6;

      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:758',regex1.sticky);
      // expected output: true
      let ret = regex1.test(str1)
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:761',ret);
      // expected output: true 

      regex1.lastIndex = 0;
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:765',regex1.test(str1));
      // #END

      expect(regex1.sticky).toEqual(true);
      expect(regex1.test(str1)).toEqual(false);
    });

    test("reg-replace-innervar", () => {


















    })
    

    test("reg-speed-0", () => {







    })
    
    test("reg-speed-1", () => {







    })
    

    test('test', () => {
      // #TEST RegExp.test
      const str = 'table football';
      const regex = new RegExp('foo*');
      const globalRegex = new RegExp('foo*', 'g');

      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:821',regex.test(str));
      // // expected output: true

      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:824',globalRegex.lastIndex);
      // // expected output: 0

      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:827',globalRegex.test(str));
      // // expected output: true

      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:830',globalRegex.lastIndex);
      // // expected output: 9

      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:833',globalRegex.test(str));
      // // expected output: false

      // #END

      expect(regex.test(str)).toEqual(true);
      expect(globalRegex.lastIndex).toEqual(0);
      expect(globalRegex.test(str)).toEqual(true);
      expect(globalRegex.lastIndex).toEqual(9);
      expect(globalRegex.test(str)).toEqual(false);

      const re = new RegExp('hello', 'g');
      const str1 = 'hello world';
      const str2 = 'hello there';
      expect(re.test(str1)).toEqual(true);
      expect(re.lastIndex).toEqual(5);
      expect(re.test(str2)).toEqual(false);
      expect(re.lastIndex).toEqual(0);

      const re1 = new RegExp('(\\d{3})-(\\d{2})-(\\d{4})');
      expect(re1.test('123-45-6789')).toEqual(true);
      expect(re1.test('123-45-678')).toEqual(false);

      const re2 = /^(http|https):\/\/[\w\-]+(\.[\w\-]+)*(:\d+)?(\/[\w\-./?%&=]*)?$/;
      expect(re2.test('https://www.example.com')).toEqual(true);
      expect(re2.test('http://127.0.0.1:8080')).toEqual(true);
      expect(re2.test('www.example.com')).toEqual(false);
      expect(re2.test('https:/www.example.com')).toEqual(false);
      expect(re2.test('https:/www.example.com@foo')).toEqual(false);
      expect(re2.test('123')).toEqual(false);

      const re3 = /^1[3-9]\d{9}$/;
      expect(re3.test('13912345678')).toEqual(true);
      expect(re3.test('15812345678')).toEqual(true);
      expect(re3.test('12912345678')).toEqual(false);
      expect(re3.test('1391234')).toEqual(false);
      expect(re3.test('1581234567a')).toEqual(false);

      const re4 = /[\u4E00-\u9FA5]/;
      expect(re4.test('测试')).toEqual(true);
      expect(re4.test('123')).toEqual(false);
      expect(re4.test('abc')).toEqual(false);

      const re5 = /^#([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$/;
      expect(re5.test('#b8b8b8')).toEqual(true);
      expect(re5.test('#b8b')).toEqual(true);
      expect(re5.test('#b8b8b81')).toEqual(false);
      expect(re5.test('#b8b8b')).toEqual(false);
      expect(re5.test('b8b8b')).toEqual(false);

      const re6 = new RegExp('hello', 'i');
      expect(re6.test('Hello')).toEqual(true);

      const re7 = new RegExp('^Hello', 'm');
      expect(re7.test('Hello\nWorld')).toEqual(true);

      // const re8 = new RegExp('\\u{1F602}', 'u');
      // expect(re8.test('😂')).toEqual(true);
      // expect(re8.test('😊')).toEqual(false);

      const re9 = new RegExp('a\\d', 'y');
      expect(re9.test('a1a2a3')).toEqual(true);
      expect(re9.test('a1a2a3')).toEqual(true);
      expect(re9.test('a1a2a3')).toEqual(true);
      expect(re9.test('a1a2a3')).toEqual(false);

      const re10 = new RegExp('^foo.bar$', 's');
      expect(re10.test('foo\nbar')).toEqual(true);

      // const re11 = /(?=a)?b/;
      // expect(re11.test("b")).toEqual(true);

      const isValidIdentifierName = (str: string): boolean => {
        const reg =
          /^(?!(?:break|case|catch)$)[$_\p{ID_Start}][$\u200c\u200d\p{ID_Continue}]*$/u;
        return reg.test(str);
      }
      expect(isValidIdentifierName("break")).toEqual(false);
      expect(isValidIdentifierName("foo")).toEqual(true);
      expect(isValidIdentifierName("cases")).toEqual(true);

      const isASCIIIDPart = (char: string): boolean => {
        return /^(?=\p{ASCII}$)\p{ID_Start}$/u.test(char);
      }
      expect(isASCIIIDPart("a")).toEqual(true);
      expect(isASCIIIDPart("α")).toEqual(false);
      expect(isASCIIIDPart(":")).toEqual(false);

      var regex8 = /foo/g;
      // regex.lastIndex is at 0
      let a1 = regex8.test("foo"); // true
      let b1 = regex8.lastIndex
      // regex.lastIndex is now at 3
      let a2 = regex8.test("foo"); // false
      let b2 = regex8.lastIndex
      expect([a1, a2, b1, b2]).toEqual([true, false, 3, 0]);






    })
    test('exec', () => {

      const reg = /([-+]?((\d+\.\d+)|((\d+)|(\.\d+)))(?:e[-+]?\d+)?)/g
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:939',"onLoad", reg)
      let str = 'L 97.55,34.55,0-1'
      let match: null | RegExpExecArray
      str = str.slice(1);
      match = reg.exec(str);
      let arrayRet = [match]
      for (let i = 0; i < 5; i++) {
        __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:946',match, '--')
        match = reg.exec(str);
        arrayRet.push(match)

      }





      const pattern = new RegExp('hello');
      const result = pattern.exec('hi there');
      expect(result).toEqual(null);

      // #TEST RegExp.exec
      const pattern1 = new RegExp('hello');
      const result1 = pattern1.exec('hello world')!;
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:963',result1[0]) //'hello'
      __f__('log','at uni_modules/uts-tests/utssdk/RegExp.uts:964',result1.index) //0
      // #END

      expect(result1[0]).toEqual('hello');
      expect(result1.index).toEqual(0);
      expect(result1.input).toEqual("hello world");
































































































    })
  })
}
