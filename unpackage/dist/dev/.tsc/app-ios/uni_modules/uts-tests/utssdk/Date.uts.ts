import { describe, test, expect, Result } from './tests.uts'


function getPastTwoYearsDates(limit:number): string[] {
  const dates: string[] = [];
  const endDate = new Date("2024-12-10");
  endDate.setDate(endDate.getDate() - 1); // 截止到昨天
  endDate.setHours(0); // 清除时间部分

  const startDate = new Date(endDate.getTime());
  if(limit == 1){
	startDate.setMonth(startDate.getMonth() - 1);
  }else{
	  startDate.setMonth(startDate.getMonth() - 10);
  }
  

  const currentDate = new Date(startDate.getTime());

  while (currentDate.getTime() <= endDate.getTime()) {
    dates.push(formatDate(currentDate));
    currentDate.setDate(currentDate.getDate() + 1);
  }

  return dates;
}

function formatDate(date: Date): string {
  const year = date.getFullYear();
  const month = (date.getMonth() + 1).toString().padStart(2, '0');
  const day = (date.getDate()).toString().padStart(2, '0');
  return `${year}-${month}-${day}`;
}



export function testDate(): Result {
  return describe("Date", () => {
    test('now', () => {











      // #TEST Date.now
      const start = Date.now()
      // this example takes 2 seconds to run
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:54','starting timer...')
      // expected output: starting timer...
      setTimeout(() => {
        const millis = Date.now() - start
        __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:58',`seconds elapsed = ${Math.floor(millis / 1000)}`)
        // expected output: seconds elapsed = 2
      }, 2000)
      // #END

      setTimeout(() => {
        const millis = Date.now() - start
        const secondsElapsed = Math.floor(millis / 1000)
        expect(secondsElapsed).toEqual(2);
      }, 2000)


    })
    test('Date-speed', () => {
      let startMill = Date.now()
      // 使用示例
      
      const dateList = getPastTwoYearsDates(1);
      // __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:76',dateList);
      const dateStrings: string[] = [
        // 基础格式
        "Dec 25, 1995",
        "01 Jan 1970 00:00:00 GMT",
        "1995-12-17T03:24:00",
        "December 17, 1995 03:24:00",
        "December 17, 95 03:24:00",
        "March 13, 08 04:20",
        "July 20, 69 20:17:40 GMT+00:00",
        "December 31, 1975, 23:15:30 GMT+11:00",
        
        // 斜杠格式
        "2023/08/13 12:35:54",
        "1995-02-14",
        "2024-01-09 22:00:00",
        "2024/5/1",
        "2024/5/1 00:00:00",
        "2024-05-01 00:00",
        "2024/05/01 00:00",
        "2024-5-1 00:00",
        
        // 扩展格式
        "Oct 31, 2020",
        "15 Apr 1985 14:30:00 GMT",
        "2020-05-20T15:30:45",
        "November 5, 2005 08:45:30",
        "September 9, 99 17:20:00",
        "August 8, 07 12:00 GMT+05:30",
        "January 1, 2023, 00:00:00 GMT-08:00",
        "2008/07/15 18:20:55",
        "2025-12-24 23:59:59",
        
        // 特殊格式
        "2023-09-01T00:00:00Z",
        "March 21, 2022 09:45:30 GMT+02:00",
        "May 5, 85 05:05:05 GMT-12:00",
        "April 30, 1999, 19:20:21 GMT+09:00",
        "2030-07-04 18:30:00"
      ];
      let hitDate:Date[] = []
      for(let perDate of dateList){
        let perDateObj = new Date(perDate)
      	for(let dateStr of dateStrings){
          let perNewDate = new Date(dateStr)
      		if(perNewDate.getDate() == perDateObj.getDate() ){
      			hitDate.push(perNewDate)
      		}
      	}
      }
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:126',hitDate.length)
      let diffMill = Date.now() - startMill
      expect(diffMill < 2000).toEqual(true)
      
      let nextDateList:Array<Date> = []
      const dateList2 = getPastTwoYearsDates(2);
      for(let perDate of dateList2){
      	let perDateObj = new Date(perDate)
      	nextDateList.push(perDateObj)
      }
      let startMill2 = Date.now()
      // 使用示例





      let diffMill2 = Date.now() - startMill2
      
      expect(diffMill2 < 200).toEqual(true)
      
      
      let startMill3 = Date.now()
      let millList:Array<string> = []
      // 使用示例
      for(let perDateObj of nextDateList){
      	millList.push(perDateObj.toString())
      }
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:154',millList.length)
      let diffMill3 = Date.now() - startMill3
      
      expect(diffMill3 < 500).toEqual(true)
      
      let startMill4 = Date.now()
      // 使用示例





      let diffMill4 = Date.now() - startMill2
      expect(diffMill4 < 500).toEqual(true)
      
      let startMill5 = Date.now()
      let millList5:Array<string> = []
      // 使用示例





      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:177',millList.length)
      let diffMill5 = Date.now() - startMill5
      expect(diffMill5 < 200).toEqual(true)
      
    })
    test('new Date', () => {
      // #TEST Date.Constructor
      const futureDate = new Date();
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:185',futureDate)//日期和时间
      // #END
      // #TEST Date.Constructor_1
      let date1 = new Date('1992-02-02');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:189',date1.getTime()) // 696988800000
      // #END
      // #TEST Date.Constructor_2
      let date7 = new Date(2016, 6, 6, 14, 6, 59, 1000)
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:193',date7.getMinutes()) //7
      // #END
      expect(date7.getMinutes()).toEqual(7);


      expect(date1.getTime()).toEqual(696988800000);



































































    })

    test('valueOf', () => {
      // #TEST Date.valueOf
      const date1 = new Date('December 17, 1995 03:24:00');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:271',date1.valueOf())//819141840000
      // #END



        expect(date1.valueOf()).toEqual(819141840000);
        const date2 = new Date('1995-12-17T03:24:00');
        expect(date2.valueOf()).toEqual(819141840000);



    })
    test('parse', () => {
      // #TEST Date.parse
      const unixTimeZero = Date.parse('01 Jan 1970 00:00:00 GMT');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:286','Unix time zero:', unixTimeZero); // 0

      const javaScriptRelease = Date.parse('04 Dec 1995 00:12:00 GMT');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:289','JavaScript release:', javaScriptRelease); // 818035920000
      // #END

      expect(unixTimeZero).toEqual(0);
      expect(javaScriptRelease).toEqual(818035920000);
    });

    test('toTimeString', () => {
      const date1 = new Date('01 Jan 1970 00:00:00 GMT');
      const date2 = new Date('December 17, 1995 03:24:00');

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:300',date1.toTimeString())//"08:00:00 GMT+0800 (中国标准时间)"



      // expect(date1.toTimeString()).toEqual("08:00:00 GMT+0800 (中国标准时间)");
      // expect(date2.toTimeString()).toEqual("03:24:00 GMT+0800 (中国标准时间)");







    })

    test('toXString', () => {














































    })


    test('newDateTest', () => {











    })

    test('getDate', () => {
      // #TEST Date.getDate

      // Common variables
      const birthday = new Date('August 19, 1975 23:15:30');
      const firstMillisecondDate = new Date(2016, 6, 6);
      const previousMillisecondDate = new Date(2016, 6, 6, 0, 0, 0, -1);
      const finalMillisecondDate = new Date(2016, 6, 6, 23, 59, 59, 999);
      const subsequentMillisecondDate = new Date(2016, 6, 6, 23, 59, 59, 1000);

      const firstMonthBoundaryDate = new Date(2016, 1, 29);
      const previousMonthBoundaryDate = new Date(2016, 1, 29, 0, 0, 0, -1);
      const finalMonthBoundaryDate = new Date(2016, 1, 29, 23, 59, 59, 999);
      const subsequentMonthBoundaryDate = new Date(2016, 1, 29, 23, 59, 59, 1000);

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:394','Birthday date:', birthday.getDate()); // 19

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:396','First millisecond date:', firstMillisecondDate.getDate()); // 6
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:397','Previous millisecond date:', previousMillisecondDate.getDate()); // 5
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:398','Final millisecond date:', finalMillisecondDate.getDate()); // 6
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:399','Subsequent millisecond date:', subsequentMillisecondDate.getDate()); // 7

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:401','First millisecond (month boundary) date:', firstMonthBoundaryDate.getDate()); // 29
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:402','Previous millisecond (month boundary) date:', previousMonthBoundaryDate.getDate()); // 28
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:403','Final millisecond (month boundary) date:', finalMonthBoundaryDate.getDate()); // 29
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:404','Subsequent millisecond (month boundary) date:', subsequentMonthBoundaryDate.getDate()); // 1


      // safari 15不支持此格式的日期字符串
      const parsedDate = Date.parse("2024-01-09 22:00:00");
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:409','Parsed date:', parsedDate); // 1704808800000


      // #END
      expect(birthday.getDate()).toEqual(19);
      expect(firstMillisecondDate.getDate()).toEqual(6);
      expect(previousMillisecondDate.getDate()).toEqual(5);
      expect(finalMillisecondDate.getDate()).toEqual(6);
      expect(subsequentMillisecondDate.getDate()).toEqual(7);

      expect(firstMonthBoundaryDate.getDate()).toEqual(29);
      expect(previousMonthBoundaryDate.getDate()).toEqual(28);
      expect(finalMonthBoundaryDate.getDate()).toEqual(29);
      expect(subsequentMonthBoundaryDate.getDate()).toEqual(1);





        expect(parsedDate).toEqual(1704808800000);




    });

    test('getDay', () => {
      // #TEST Date.getDay

      const birthday = new Date('August 19, 1975 23:15:30');
      const firstMillisecondDay = new Date(2016, 6, 6);
      const previousMillisecondDay = new Date(2016, 6, 6, 0, 0, 0, -1);
      const finalMillisecondDay = new Date(2016, 6, 6, 23, 59, 59, 999);
      const subsequentMillisecondDay = new Date(2016, 6, 6, 23, 59, 59, 1000);

      const firstWeekBoundaryDay = new Date(2016, 6, 9);
      const previousWeekBoundaryDay = new Date(2016, 6, 9, 0, 0, 0, -1);
      const finalWeekBoundaryDay = new Date(2016, 6, 9, 23, 59, 59, 999);
      const subsequentWeekBoundaryDay = new Date(2016, 6, 9, 23, 59, 59, 1000);

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:449','Birthday day:', birthday.getDay()); // 2 (Tuesday)

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:451','First millisecond day:', firstMillisecondDay.getDay()); // 3 (Wednesday)
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:452','Previous millisecond day:', previousMillisecondDay.getDay()); // 2 (Tuesday)
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:453','Final millisecond day:', finalMillisecondDay.getDay()); // 3 (Wednesday)
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:454','Subsequent millisecond day:', subsequentMillisecondDay.getDay()); // 4 (Thursday)

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:456','First millisecond (week boundary) day:', firstWeekBoundaryDay.getDay()); // 6 (Saturday)
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:457','Previous millisecond (week boundary) day:', previousWeekBoundaryDay.getDay()); // 5 (Friday)
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:458','Final millisecond (week boundary) day:', finalWeekBoundaryDay.getDay()); // 6 (Saturday)
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:459','Subsequent millisecond (week boundary) day:', subsequentWeekBoundaryDay.getDay()); // 0 (Sunday)

      // #END
      expect(birthday.getDay()).toEqual(2);
      expect(firstMillisecondDay.getDay()).toEqual(3);
      expect(previousMillisecondDay.getDay()).toEqual(2);
      expect(finalMillisecondDay.getDay()).toEqual(3);
      expect(subsequentMillisecondDay.getDay()).toEqual(4);

      expect(firstWeekBoundaryDay.getDay()).toEqual(6);
      expect(previousWeekBoundaryDay.getDay()).toEqual(5);
      expect(finalWeekBoundaryDay.getDay()).toEqual(6);
      expect(subsequentWeekBoundaryDay.getDay()).toEqual(0);
    });


    test('getFullYear', () => {
      // #TEST Date.getFullYear

      const moonLanding = new Date('July 20, 69 00:20:18');
      const firstMillisecondYear = new Date(2016, 0);
      const previousMillisecondYear = new Date(2016, 0, 1, 0, 0, 0, -1);
      const finalMillisecondYear = new Date(2016, 11, 31, 23, 59, 59, 999);
      const subsequentMillisecondYear = new Date(2016, 11, 31, 23, 59, 59, 1000);

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:484','Moon landing year:', moonLanding.getFullYear()); // 1969

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:486','First millisecond year:', firstMillisecondYear.getFullYear()); // 2016
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:487','Previous millisecond year:', previousMillisecondYear.getFullYear()); // 2015
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:488','Final millisecond year:', finalMillisecondYear.getFullYear()); // 2016
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:489','Subsequent millisecond year:', subsequentMillisecondYear.getFullYear()); // 2017

      // #END

      expect(moonLanding.getFullYear()).toEqual(1969);
      expect(firstMillisecondYear.getFullYear()).toEqual(2016);
      expect(previousMillisecondYear.getFullYear()).toEqual(2015);
      expect(finalMillisecondYear.getFullYear()).toEqual(2016);
      expect(subsequentMillisecondYear.getFullYear()).toEqual(2017);
    });


    test('getHours', () => {
      // #TEST Date.getHours
      const birthday = new Date('March 13, 08 04:20');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:504','Birthday hours:', birthday.getHours()); // 4

      const date1 = new Date(2016, 6, 6, 13);
      const date2 = new Date(2016, 6, 6, 13, 0, 0, -1);
      const date3 = new Date(2016, 6, 6, 13, 59, 59, 999);
      const date4 = new Date(2016, 6, 6, 13, 59, 59, 1000);

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:511','First millisecond hours:', date1.getHours()); // 13
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:512','Previous millisecond hours:', date2.getHours()); // 12
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:513','Final millisecond hours:', date3.getHours()); // 13
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:514','Subsequent millisecond hours:', date4.getHours()); // 14
      // #END

      expect(birthday.getHours()).toEqual(4);
      expect(date1.getHours()).toEqual(13);
      expect(date2.getHours()).toEqual(12);
      expect(date3.getHours()).toEqual(13);
      expect(date4.getHours()).toEqual(14);
    });


    test('getMilliseconds', () => {
      const moonLanding = new Date('July 20, 69 00:20:18');
      moonLanding.setMilliseconds(123);
      expect(moonLanding.getMilliseconds()).toEqual(123);

      // first millisecond
      expect(new Date(2016, 6, 6).getMilliseconds()).toEqual(0);
      // previous millisecond
      expect(new Date(2016, 6, 6, 0, 0, 0, -1).getMilliseconds()).toEqual(999);
      // final millisecond
      expect(new Date(2016, 6, 6, 23, 59, 59, 999).getMilliseconds()).toEqual(999);
      // subsequent millisecond
      expect(new Date(2016, 6, 6, 23, 59, 59, 1000).getMilliseconds()).toEqual(0);
    })
    test('getMinutes', () => {
      // #TEST Date.getMinutes
      const birthday = new Date('March 13, 08 04:20');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:542','Birthday minutes:', birthday.getMinutes()); // 20

      const date1 = new Date(2016, 6, 6, 14, 6);
      const date2 = new Date(2016, 6, 6, 14, 6, 0, -1);
      const date3 = new Date(2016, 6, 6, 14, 6, 59, 999);
      const date4 = new Date(2016, 6, 6, 14, 6, 59, 1000);

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:549','First millisecond minutes:', date1.getMinutes()); // 6
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:550','Previous millisecond minutes:', date2.getMinutes()); // 5
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:551','Final millisecond minutes:', date3.getMinutes()); // 6
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:552','Subsequent millisecond minutes:', date4.getMinutes()); // 7
      // #END

      expect(birthday.getMinutes()).toEqual(20);
      expect(date1.getMinutes()).toEqual(6);
      expect(date2.getMinutes()).toEqual(5);
      expect(date3.getMinutes()).toEqual(6);
      expect(date4.getMinutes()).toEqual(7);
    });

    test('getMonth', () => {
      // #TEST Date.getMonth

      const moonLanding = new Date('July 20, 69 00:20:18');
      const firstMillisecondMonth = new Date(2016, 6);
      const previousMillisecondMonth = new Date(2016, 6, 0, 0, 0, 0, -1);
      const finalMillisecondMonth = new Date(2016, 6, 31, 23, 59, 59, 999);
      const subsequentMillisecondMonth = new Date(2016, 6, 31, 23, 59, 59, 1000);

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:571','Moon landing month:', moonLanding.getMonth()); // 6

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:573','First millisecond month:', firstMillisecondMonth.getMonth()); // 6
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:574','Previous millisecond month:', previousMillisecondMonth.getMonth()); // 5
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:575','Final millisecond month:', finalMillisecondMonth.getMonth()); // 6
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:576','Subsequent millisecond month:', subsequentMillisecondMonth.getMonth()); // 7

      // #END

      expect(moonLanding.getMonth()).toEqual(6);
      expect(firstMillisecondMonth.getMonth()).toEqual(6);
      expect(previousMillisecondMonth.getMonth()).toEqual(5);
      expect(finalMillisecondMonth.getMonth()).toEqual(6);
      expect(subsequentMillisecondMonth.getMonth()).toEqual(7);
    });


    test('getSeconds', () => {
      // #TEST Date.getSeconds
      const moonLanding = new Date('July 20, 69 00:20:18');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:591','Moon landing seconds:', moonLanding.getSeconds()); // 18

      const date1 = new Date(2016, 6, 6, 14, 16, 30);
      const date2 = new Date(2016, 6, 6, 14, 16, 30, -1);
      const date3 = new Date(2016, 6, 6, 14, 16, 30, 999);
      const date4 = new Date(2016, 6, 6, 14, 16, 30, 1000);

      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:598','First millisecond seconds:', date1.getSeconds()); // 30
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:599','Previous millisecond seconds:', date2.getSeconds()); // 29
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:600','Final millisecond seconds:', date3.getSeconds()); // 30
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:601','Subsequent millisecond seconds:', date4.getSeconds()); // 31
      // #END

      expect(moonLanding.getSeconds()).toEqual(18);
      expect(date1.getSeconds()).toEqual(30);
      expect(date2.getSeconds()).toEqual(29);
      expect(date3.getSeconds()).toEqual(30);
      expect(date4.getSeconds()).toEqual(31);
    });

    test('getTime', () => {
      // #TEST Date.getTime
      const moonLanding = new Date('July 20, 69 20:17:40 GMT+00:00');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:614',moonLanding.getTime()); // -14182940000

      const dateEpoch = new Date(0);
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:617',dateEpoch.getTime()); // 0

      const dateOneMillisecond = new Date(1);
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:620',dateOneMillisecond.getTime()); // 1
      // #END

      expect(moonLanding.getTime()).toEqual(-14182940000);
      expect(new Date(0).getTime()).toEqual(0);
      expect(new Date(1).getTime()).toEqual(1);
    });

    test('setDate', () => {
      // #TEST Date.setDate
      const event = new Date('August 19, 1975 23:15:30');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:631','Original date:', event.getDate()); // 19

      event.setDate(24);
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:634','Updated date (24):', event.getDate()); // 24

      event.setDate(32);
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:637','Updated date (32):', event.getDate()); // 1
      // #END

      expect(event.getDate()).toEqual(1);
    });

    test('setFullYear', () => {
      // #TEST Date.setFullYear
      const event = new Date('August 19, 1975 23:15:30');
      event.setFullYear(1969);
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:647','Updated year:', event.getFullYear()); // 1969
      // #END

      expect(event.getFullYear()).toEqual(1969);
    });

    test('setHours', () => {
      // #TEST Date.setHours
      const event = new Date('August 19, 1975 23:15:30');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:656','Original hours:', event.getHours()); // 23

      event.setHours(20);
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:659','Updated hours:', event.getHours()); // 20
      // #END

      expect(event.getHours()).toEqual(20);
    });

    test('setMilliseconds', () => {
      // #TEST Date.setMilliseconds
      const event = new Date('August 19, 1975 23:15:30');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:668','Original milliseconds:', event.getMilliseconds()); // 0

      event.setMilliseconds(456);
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:671','Updated milliseconds:', event.getMilliseconds()); // 456
      // #END


      expect(event.getMilliseconds()).toEqual(456);
    });

    test('setMinutes', () => {
      // #TEST Date.setMinutes
      const event = new Date('August 19, 1975 23:15:30');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:681','Original minutes:', event.getMinutes()); // 15

      event.setMinutes(45);
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:684','Updated minutes:', event.getMinutes()); // 45
      // #END

      expect(event.getMinutes()).toEqual(45);
    });

    test('setMonth', () => {
      // #TEST Date.setMonth
      const event = new Date('August 19, 1975 23:15:30');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:693','Original month:', event.getMonth()); // 7 (August)

      event.setMonth(3);
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:696','Updated month:', event.getMonth()); // 3 (April)
      // #END

      expect(event.getMonth()).toEqual(3);
    });

    test('setSeconds', () => {
      // #TEST Date.setSeconds
      const event = new Date('August 19, 1975 23:15:30');
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:705','Original seconds:', event.getSeconds()); // 30

      event.setSeconds(42);
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:708','Updated seconds:', event.getSeconds()); // 42
      // #END

      expect(event.getSeconds()).toEqual(42);
    });

    test('setTime', () => {
      // #TEST Date.setTime
      const launchDate = new Date('July 1, 1999, 12:00:00');

      const futureDate = new Date();
      futureDate.setTime(launchDate.getTime());
      __f__('log','at uni_modules/uts-tests/utssdk/Date.uts:720','Future date time:', futureDate.getTime()); // Should match launchDate.getTime()
      // #END

      expect(futureDate.getTime()).toEqual(launchDate.getTime());
    });

  })
}