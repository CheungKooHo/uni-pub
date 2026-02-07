import { testa } from "@/uni_modules/uts-test-a";

export function testb() {
	const res = testa()
  if (res == 'a1') {
    	__f__('log','at uni_modules/uts-test-b/utssdk/index.uts:6',"uts-test-a pulgin testa function be called");
  }
	__f__('log','at uni_modules/uts-test-b/utssdk/index.uts:8',"uts-test-b plugin testb function be called");                                  
} 