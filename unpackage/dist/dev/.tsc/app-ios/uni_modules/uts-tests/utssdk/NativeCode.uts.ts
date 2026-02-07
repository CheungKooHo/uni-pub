import { describe, test, expect, Result } from './tests.uts'




export function testNativeCode(): Result {
  return describe("mix-native-code-work", () => {
    test('getStrFromNativeCode', () => {




      expect(NativeCode.getNativeStr()).toEqual("iOS-code");




    })
  })
}
