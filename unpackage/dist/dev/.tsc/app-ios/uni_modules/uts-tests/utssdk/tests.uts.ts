import { Matchers, NumberMatchers } from './Matchers.uts'

export const describes = new Map<string, Result>()


















export class Result {
    total = 0
    passed: string[] = []
    failed: string[] = []
}



let result: Result = new Result()

export function describe(name: string, fn: () => void): Result {
    result = new Result()
    describes.set(name, result)
    fn()
    return result
}

export function test(name: string, fn: () => void) {
    try {
        fn()
        // __f__('log','at uni_modules/uts-tests/utssdk/tests.uts:42','push....', name)
        result.passed.push(name)
        // __f__('log','at uni_modules/uts-tests/utssdk/tests.uts:44','push....', result.passed.length)
    } catch (e) {
        if (e instanceof Error) {
            result.failed.push(`${name}:\n${(e as Error).message}`)
        } else {
            result.failed.push(`${name}:\n${e}`)
        }

    }
    result.total++
}

export function expect<T>(value: T): Matchers<T> {
    return new Matchers(value);
}

export function expectNumber(value: number): NumberMatchers {
    return new NumberMatchers(value);
}
