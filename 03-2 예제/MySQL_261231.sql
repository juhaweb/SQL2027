-- 현재 MySQL이라는 이름의 DBMS에 만들어져 있는 DATABASE 목록 보기
show databases;

/* 특정 테이블에 저장된 모든 열의 데이터들 조회(검색)
	작성 문법
			select 조회할데이터가_세로방향으로_저장된_열명1, 열명2, 열명3
            from 조회할_테이블명;

	작성 문법2
			select *
            from 조회할_테이블명;
*/
-- member 테이블에서 회원아이디(member_id), 회원이름(member_name), 회원주소(member_addr) 조회
select member_id, member_name, member_addr
from member;

select *
from member;

-- 회원테이블에 저장된 데이터들 중에서 이름이 아이유인 회원의 모든 열 데이터 조회
select * 
from member
where member_name = '아이유';

-- 맛보기 끝 
-- ------------------------------------------------------------------------------

-- -----------------------------------
--  데이터베이스 개체
-- -----------------------------------
/*
	개체(객체) ? 데이터로 표현하고자 하는 데이터베이스의 구성요소
    
    개체 종류 : 테이블, 인덱스, 뷰, 스토어드프로시저, 트리거, 함수, 커서 등......
    
    1. 인덱스(index) 개체 
	- 데이터베이스 테이블에 저장된 데이터의 검색속도를 향상시키기 위한 개체.
*/
-- 인덱스 개체를 사용 하지 않고 member 테이블에 저장되어 있는 이름이 아이유인 한사람의 정보를 조회.
select * from member
where member_name = '아이유';
/*
	1.1. 인덱스 개체 만들기 문법
			create index 인덱스개체명 on 테이블명(열명);
*/
-- member 테이블의 member_name열에 대한 빠른속도로 데이터를 조회 하기 위해 인덱스 개체를 생성하자.
create index idx_member_name on member(member_name);

-- idx_member_name 이라는 이름의 인덱스 개체를 생성하고 나서 
-- member 테이블에 저장되어 있는 이름이 아이유인 한살함의 정보를 조회 
select * from member
where member_name = '아이유';     --  커서가 있는 줄의 코드 실행 ctrl + Enter

-- -----------------------------------------------------------------------------------------
/*
	뷰 개체 ?   가상의 테이블(가짜 테이블)
    
    뷰 개체 생성 문법
		create view 생성할뷰명
        as select * from 테이블명;
*/
-- member 테이블과 연결되는 회원 뷰 개체(member_view 개체) 생성
create view member_view
as select * from member;

-- member 테이블명이 아닌~~  회원 뷰 개체(member_view 개체)명으로  member테이블 데이터 조회
select * from member_view;

/* 테이블명을 사용하지 않고, 굳이 뷰명을 사용하여 조회한 이유는?
	1. member 테이블을 직접 조작하면 데이터가 변경되거나 삭제 될수 있어 보안에 좋지 않음.
	   그래서 뷰명으로 조회 하면 member테이블을 직접 만져서 조회하지 않기 때문에 보안에 좋음.
    2. 길이가 긴 select sql문장을 간략하게 뷰 개체로 만들수 있음.    
*/
-- ----------------------------------------------------------------------------
/*
	스토어드 프로시저 개체 ?   프로그램 코드를 묶어 놓은 함수와 같은 개체
*/
-- 회원 테이블(member)의  member_name열에 저장된 값이 '나훈아'인  행에 관한 모든 열의 값을 조회.
-- 의미 : 이름이 '나훈아' 인 회원 정보 조회.
select * from member where member_name  =  '나훈아';

-- 상품 테이블(product)에 저장된 product_name 열에 값이 '삼각김밥'인 행에 관한 모든 열의 값을 조회.
-- 의미 : 상품이름이 '삼각김밥' 인 정보 조회.
select * from product where product_name = '삼각김밥';

# 참고 -> 조회 결과를 보면 매번 두 줄 SQL을 입력해야 한다면 상당히 불편할 것이고
# 		SQL의 문법을 잊어버리거나 오타를 입력할수도 있습니다. 
#       두 줄의 SELECT SQL문을 하나로 묶어서 관리 하는 스토어드 프로시저 개체를 만들어 사용하자 

/*
	스토어드 프로시저 개체 생성 문법
    
		DELIMITER //
        
			CREATE PROCEDURE 스토어드프로시저이름()
            BEGIN
					프로그래밍할 SQL문장1;
                    프로그래밍할 SQL문장2; 
            END //
        
        DELIMITER ;
        

      참고. 위 첫 행과 마지막 행에 구분 문자라는 의미의 DELIMITER // 와 
           DELIMITER ; 문을 작성 하였는데...
           일단 이것은 스토어드 프로시저를 만들기 위해 묶어 주는 약속의 문법 이라고 생각 하면됩니다.
*/
-- 위 두 select 문을  하나의 기능인 스토어드 프로시저 개체로 만들어 보겠습니다.
DELIMITER //
	CREATE PROCEDURE myProc()
	BEGIN
			select * from member where member_name = '나훈아';
			select * from product where product_name = '삼각김밥'; 
	END //
DELIMITER ;
/*
	바로 윗 줄에서 만든 myProc 라는 이름의 스토어드프로시저 개체를 호출해서 실행하기 위한 문법

		CALL 스토어드프로시저명();
*/
CALL myProc();
CALL myProc();

-- --------------------------------------------------------------
--  기본 중에 기본 select ~ from ~ where
-- --------------------------------------------------------------

-- 주제 : 기본 조회문 select ~ from 절 배우기 

/*
  use 문 
	- select 문으로 테이블에 저장된 데이터를 조회 하기 전에 
	  먼저 사용할 데이터베이스를 선택할때 작성하는 예약어.
      
	- 작성 방법
				use 데이터베이스명;
*/
-- market_db 데이터베이스 선택
use market_db;

/*	
	select 문?
    - 특정 테이블에 저장되어 있는 행 데이터를 조회하여 가져올때 사용되는 구문.
    
    select 전체 작성 문법
    
			select 조회할_데이터가_저장되어있는_열명
            from   조회할_데이터가_저장된_테이블명
            where  조건값으로_사용될_데이터가_저장된_열명  =  조건값
            grop by 그룹으로_묶을_데이터들이_저장된_열명
            having  조건식
            order by 정렬할_데이터가_저장된_열명 asc 또는 desc
            limit 숫자;
            
	select 전체 작성 문법 짧게
			
			select 열명
            from  테이블명
            where 조건열명 = 조건값
            grop by 그룹열명
            having 조건식
            order by 열명 asc 또는 desc
            limit 숫자;
  
  -------------------------------------------------------
  
  select 핵심 문법1.
		
			select 조회할_데이터가_저장되어있는_열명, 열명2, 열명3
            from   조회할_데이터가_저장된_테이블명
            where  조건값으로_사용될_데이터가_저장된_열명  =  조건값

*/
-- 실습0. member 테이블의 모든 열의 세로칸에 저장된 데이터를 조회 
select mem_id, mem_name, mem_number, addr, phone1, phone2, height, debut_date
from   member;

-- select -> 테이블에서 데이터를 조회해서 가져올때 사용하는 예약어.
--  *     -> 조회해 올 데이터가 저장된 모든열명을 의미 하는 기호.
-- from   -> 테이블에서 데이터를 조회해 온다는 의미의 예약어.
-- member -> 조회할 데이터가 저장된 테이블명.
select *
from member;
-- 풀어서 해석하면 member테이블에 저장된 모든 열의 데이터들을 조회해서 가져오라~  의미 

-- 실습1. 회원테이블(member)에 그룹이름이 저장된 member_name열의 데이터들만 조회 
-- 작성 문법
-- select 조회할_데이터가_저장된_열명  from  조회할_테이블명;
select    mem_name               from  member;

-- 실습2. 회원테이블(member)에 주소addr, 입사년도debut_date, 그룹이름mem_name열의 데이터들만 조회
select                        addr,       debut_date,       mem_name   from  member;

-- 실습3. 회원테이블(member)에 조회할 열명 대신 별칭을 지어서 조회딘 결과창에 보여주기 위해서는
--       다음 문법을 사용해서 조회 해 오자.
-- 				select 열명1 as 별칭명1,   열명2 as 별칭명2
--              from   테이블명;
--  또는 
--              select 열명1 별칭명1,  열명2 별칭명2
-- 				from   테이블명;				
select mem_name "그룹명", addr as "주소", debut_date as "데뷔일자" 
from  member;

-- 실습4. 회원테이블(member)에서  회원그룹명(mem_name열에 저장된 데이터들)이 
--       '블랙핑크'와 같은 행이 있는 모든 열의 데이터를 조회
-- 문법
--      select 조회할_데이터가_칸에_저장된_열명
--      from   조회할_테이블명
--      where  조건에서_사용할_데이터가_저장된_열명  =  같은지_비교할_조건값;

select *
from member
where mem_name = '블랙핑크';

-- 실습5. member 테이블에서 회원그룹인원(mem_number열의 데이터)이 4명인 그룹의 모든 열의 데이터 조회 
select * from member where mem_number = 4;

-- 참고. 피연산자 와 연산자 
--  피연산자    <---  비교 또는 계산하기위한 데이터 
--  연산자      <---  피연산자를 통해 비교 또는 계산하기 위한 기호 

-- 예.  1 + 3 에서  1과 3은 피연산자 
--                   + 는 연산자 

-- 예.   1  +  3    해석 :  +  연산자 기호로  피연산자 1 과 피연산자 3을 더합니다. 
-- 예.   1  >  3    해석 :  >  연산자 기호로  피연산자 1이 피연산자 3보다 더 큰지 비교
-- 예.   1  <= 3    해석 :  <= 연산자 기호로  피연산자 1이  피연산자 3보다 작거나 같은지 비교
-- 예.   1  >= 3    해석 :  >= 연산자 기호로  피연산자 1이  피연산자 3보다 더 크거나 같은지 비교
-- 예.   1  <  3    해석 :  <  연산자 기호로 피연산자  1이  피연산자 3보다 더 작은지 비교

-- 실습6. 관계(비교) 연산자 기호들   <=    >=     <     >
--       member테이블에서 회원 그룹 평균키들(height열에 저장된 데이터들) 중에서 데이터가 162이상인 
--       회원그룹의 아이디들(mem_id열에 저장된 데이터들)과 
--       회원그룹명들(mem_name열에 저장된 데이터들)을 조회 
select  mem_id, mem_name 
from member
where height >= 162;

-- 실습 7.1  관계(비교) 연산자 기호들    <=    >=    <    >
--          논리 연산자 기호들       AND     OR

-- | AND는 두 조건을 모두 만족해야 하고 OR는 하나만 맞아도 됩니다. 섞어 쓸 때는 괄호로 묶어 보세요.
-- | 예를 들어 (서울 또는 경기) AND 4인조라면 두 지역 모두 인원수 조건을 적용합니다.

-- member 테이블에서 
-- 조건1.회원그룹 평균키(height열에 저장된 데이터들)가 165이상이면서!
-- 조건2.그룹인원(mem_number열에 저장된 데이터들)이  6명 초과인 회원그룹들의
--
-- 회원 그룹명(mem_name열에 저장된 데이터들),
-- 그룹 평균키(height열에 저장된 데이터들),
-- 그룹인원(mem_number열에 저장된 데이터들) 조회!!!!!!!!!!
select mem_name, height, mem_number
from member
where height >= 165 and  mem_number > 6;

-- member 테이블에서 평균키가 165 이상 이거나 또는~ 그룹인원이 6명 초과인 그룹회원의?
-- 회원그룹명,  회원평균키,  회원그룹인원수  조회 
select mem_name,  height,  mem_number
from member
where height >= 165  or  mem_number >  6;

-- 실습 7-1-1. BETWEEN AND 절  미사용 해서 조회한 경우
-- 회원그룹의 평균키가 163이상  그리고  165이하인 회원그룹의 그룹명, 평균키, 그룹인원수 조회 
select mem_name, height, mem_number
from member
where height  >= 163  and  height <= 165;

/*
	BETWEEN AND 절  작성 문법
    
		where  비교할값들이저장된_열명  between  범위의최솟값  and  범위의최댓값;  
예.      where             height  between    163       and     165;
*/

-- 실습 7-1-2. BETWEEN AND절 사용 한 경우 
--  그룹의 평균키가 163이상 그리고 165이하인 회원그룹의 그룹명, 평균키, 그룹 인원수 조회
select mem_name, height, mem_number
from member
where height between 163 and 165;

-- 실습 8. 그룹평균키가 165이상이거나 또는 그룹인원이 6명 초과인 
--        회원그룹명, 그룹평균키, 그룹인원 데이터 조회
select mem_name,  height,  mem_number
from member
where height >= 165  or  mem_number >  6;

-- 실습 8-1. 회원그룹이 사는 지역(addr열에 저장된 값들)이 
--          경기 또는 전남 또는 경남중 한곳이라도 해당되는 그룹의 이름, 주소 조회
--  IN()절을 사용하지 않고 조회 
select mem_name, addr
from member
where addr = '경기'  or  addr = '전남'  or  addr = '경남';

-- 실습 8-2. 회원그룹이 사는 지역(addr열에 저장된 값들)이 
--          경기 또는 전남 또는 경남중 한곳이라도 해당되는 그룹의 이름, 주소 조회
--  IN()절을 사용하여 조회 
select mem_name, addr
from member
where addr in('경기', '전남', '경남'); 

/*
  Like 
  - 문자열 데이터의 일부 글자가 열의 데이터로 포함되어 있는 행에 대한 열값 조회 하는 예약어
  
    예를 들어 그룹명(mem_name열에 저장된 값)의 첫글자가 '우'로 시작하는 단어를 포함하는
    데이터가 있는 행에 관환 열의 데이터를 조회할수 있습니다.
    
  - 문법
	where 조건열명 LIKE '우%';
*/
-- 실습9. member테이블에서 회원그룹명 중에서 '우' 단어로 시작하는 단어가 포함된 데이터가 저장 되어 있으면 
--       그 행에 관한 모든 열의 데이터 조회
select  * from member
where mem_name like '우%';

-- 실습9-1. LIKE절에 _ 언더바 기호 사용
-- member테이블에서 그룹명 중에서 앞 두글자는 상관없고 뒷 단어가 '핑크' 인  그룹 회원의 이름이 있으면?
-- 회원이름이 있는 행에 관한 모든 열의 데이터를 조회
select * from member
where mem_name like '__핑크';

-- 실습9-2. LIKE절에 %단어% 사용
-- member테이블에서  그룹명 중에서  '마' 문자를 포함하고 있는 그룹명이 있으면?
--  그 그룹의 행에 관한 모든 열의 데이터를 조회.
select * from member
where mem_name like '%마%';

-- 실습.9-2-1. LIKE절에 '%단어' 사용
-- member테이블에서 그룹명 중에서 '친구' 단어로 끝나는 그룹명이 있으면?
-- 그 해당 그룹의 행에 관한 모든 열의 데이터 조회
select * from member
where mem_name like '%친구';
/*
	서브 쿼리 구문
		-	안쪽 SELECT구문을 이용하여 조회한 결과 데이터들을 
			바깥쪽 SELECT문을 이용해 다시 조회하는 전체 구문을 말함
    
    - 문법
			  SELECT * FROM 조회할테이블명 
			  WHERE  조건열명 > (SELECT * FROM 조회할테이블명      
							   WHERE 조건열명  = 조건열과_비교할값);
*/

-- 실습10-1. 서브쿼리를 사용하지 않고 두개의 SELECT문장을 사용한 예

-- 문제. 회원 그룹명이 에이핑크인 회원그룹의 평균키보다~ 큰~ 그룹회원의 정보를 조회하고 싶다.

-- 순서1. 일단! 회원 그룹명이 에이핑크인 그룹의 평균키 164를 조회 합니다. 
select height from member
where mem_name = '에이핑크';

-- 순서2. 에이 핑크 그룹의 평균키는 순서1. 에서 조회 했으므로 164입니다.
--       where 조건절의 조건값 자리에 164를 대입해서  164보다 큰! 그룹의 이름과  평균키를 조회하면 된다.
select mem_name, height  from member
where height >  164; 

-- 실습 10-2. 서브 쿼리 사용

-- 문제. 회원 그룹명이 에이핑크인 회원그룹의 평균키보다~ 큰~ 그룹회원의 정보를 조회하고 싶다.
select mem_name, height  from member
where height >  (select height from member   
				 where mem_name = '에이핑크');
/*
서브쿼리의 중요성

동적 필터링: 서브쿼리를 사용하면, 바깥 쪽 SELECT의 조건값을 동적으로 설정할 수 있습니다. 
		   이로 인해 쿼리(SELECT문)가 더 유연해집니다.
           
복잡한 조건 처리: 서브쿼리는 복잡한 조건을 쉽게 처리할 수 있게 해 주며, 
			  특정 값을 기준으로 다른 값을 조회할 수 있습니다.
*/                 
                 
-- ------------------------------------------------------------------------
-- 연습문제
--  1번.  회원테이블에서 모든 회원의 ID와 그룹이름을 조회 해라.                
select  mem_id, mem_name from member;

--  2번.  회원테이블에서  그룹회원의 평균키가 167이상인 그룹회원의 모든 열의 정보 조회 해라.
select * from member where height >= 167;

--  3번.  회원테이블에서  그룹인원수가 5명 이하인  그룹의 이름과 인원수 조회 해라.
select mem_name, mem_number from member
where mem_number <= 5;

--  4번.  구매 테이블에서 가격이 100 이상인 구매한상품의 이름과 가격을 조회 해라.
select prod_name,  price from buy
where price  >=  100;

--  5번.  회원 테이블에서 주소가 '경기'인 회원그룹의 모든 열정보를 조회 해라.
select * from member
where  addr = '경기';

--  6번.   구매 테이블에서 '패션' 분류의 상품 이름과 구매수량을 조회 해라.
select mem_id, prod_name, amount from buy
where group_name = '패션';

-- 7번. 회원 테이블에서 '서울'에 사는 그룹회원 이름과 전화번호(국번,뒷번호 모두 포함)해서 조회해라.
select mem_name, phone1, phone2  from member
where addr = '서울';

-- 8번. 회원 테이블에서 그룹명이 '트와이스'인  그룹 회원의 모든 열정보 조회 해라 .
select * from member
where mem_name  = '트와이스';


-- 9번. '블랙핑크'라는 이름을 가진 그룹회원이 구매한 모든 제품의 정보(모든열값)를 조회 하시오.
-- 서브쿼리 사용!

-- 순서1. '블랙핑크'라는 이름을 가진 그룹회원을 식별할 유일한 고유 mem_id 열의 값 조회 
select mem_id from member
where mem_name = '블랙핑크';  -- <-- 안쪽 select로 사용하여 조회 결과 BLK 를 먼저 얻는다.

-- 순서2. 순서1에서 안쪽 select 로 조회한 블랙핑크의 BLK를  
--       where 조건식? 조건값으로 사용한 바깥쪾 select를 만들어
--       최종 블랙핑크가 구매한 모든 제품의 정보(모든 열값)을 조회 하면 된다.
select * from buy
where mem_id = ( select mem_id from member
				 where mem_name = '블랙핑크' );

--  10번. 회원 테이블에서 그룹 인원수가 8명인 그룹의 모든 열정보를 조회 하라.
select * from member where mem_number = 8;

--  11번. 구매 테이블에서 구매한 상품이름에 '지갑'단어가 포함된 상품의 모든 열정보를 조회 하라 
select * from buy where prod_name like '%지갑%';

--  12번. 회원 테이블에서 평균키가 165cm 이하인 그룹의 이름과 평균키를 조회 하라
select mem_name, height from member
where height <= 165;

--  13번. 회원 테이블에서 '여자친구' 또는 '트와이스' 그룹이름가진 모든 열정보를 조회 하라
select * from member
where mem_name in('여자친구', '트와이스');

--  14번. 구매 테이블에서 구매한 제품 수량이 3이상인 상품의 이름과 가격을 조회하라 
select prod_name, price from buy
where amount >= 3;

--  15번. 회원 테이블에서 사는지역이 '강남'인 회원의 이름과 주소를 조회 하라 <=== 조회되지 않음 
select mem_name, addr from member
where addr = '강남';

--  16번. 구매 테이블에서 '디지털' 분류의 상품 중 가격이 200이하인 구매한_상품의_이름을 조회 하라
select prod_name from buy
where group_name = '디지털' and price <= 200;

--  17번. 회원 테이블에서 그룹 평균키가 162cm이상인 그룹의 이름을 조회하라
select mem_name from member
where height >= 162;

-- 18번. 구매 테이블에서 특정그룹('블랙핑크')의 구매 내역에서 
--       가격이 50이상인 구매한_상품의_모든열 정보 조회하라
-- 서브쿼리~~~~~~~~~
select * from buy
where  price >= 50  and  
	   mem_id = (select mem_id from member 
				 where mem_name='블랙핑크');

-- ------------------------------
-- 03-2절 좀 더 깊게 알아보는 SELECT 문
-- ------------------------------                       
/*
	ORDER BY 절 
    - 최종 조회 시 어떤 특정 열의 값을 기준으로 해서 내림 차순 또는 오름 차순 정렬 해서 조회 하는 예약어.
	- 문법
			SELECT * FROM 조회할_테이블명
            WHERE 조건식
            ORDER BY 정렬할_데이터가_저장된_열명  ASC 또는 DESC;
	- 참고.
			ASC -> Ascending의 약자로 오름차순 정렬을 의미 
            DESC -> Descending의 약자로 내림차순 정렬을 의미 
*/

select * from member;

-- 실습1. 그룹 회원의 데뷔일자(debut_date열에 저장된 날짜들)를 기준으로
--       오름 차순 정렬(데뷔일자가 빠른 날짜순) 하여 조회시 ORDER BY 절을 사용합니다.
select * from member
order by debut_date  asc;

-- 실습2. 데뷔일자데이터(debut_date열에 저장된 날짜들)을 기준으로
--       내림 차순 정렬(데뷔일자가 늦은 순)하여 조회시 ORDER BY 절을 사용합니다.
select * from member
order by debut_date desc;

-- 실습3.  ORDER BY 절과 WHERE 조건절 함께 사용하기

-- 그룹 평균키(height열에 저장된 데이터들)가  164 이상인 그룹회원들의 평균키가 큰 순서대로(내림차순) 정렬 해서 
-- 그룹명(mem_name열에 저장된 데이터들), 
-- 그룹아이디(mem_id열에 저장된 데이터들),  
-- 그룹평균키(height열에 저장된 데이터들),
-- 데뷔날짜(debut_date열에 저장된 세로방향의 데이터들)  조회 !!!!!
select mem_name, mem_id, height, debut_date from member
where height >= 164
order by  height  desc;

-- 실습4. ORDER BY절과 WHERE 조건절 함께 사용하기2 
--       (정렬 조건 하나이상 설정가능)

-- 그룹 평균키(height열에 저장된 데이터들)가 큰(내림차순) 순서대로 정렬해서 조회하되,
-- 같은 평균키를 가진 그룹들이 있으면  데뷔일자가 빠른순서(오름차순)로 최종~~ 정렬해서 조회
select mem_name, mem_id, height, debut_date from member
where height >= 164
order by height desc, debut_date asc;

-- ------------------------------------------------------
-- LIMIT 예약어 :  테이블에 저장된 전체행들 중에서 
--                조회를 원하는 행의 갯수를 정해서 조회할때 사용하는 예약어.
/*	
	작성문법
			SELECT * FROM 조회할_테이블명
            WHERE 조건식
            ORDER BY 정렬할_데이터가_저장된_열명 ASC 또는 DESC
            LIMIT 조회할_행의_갯수를_숫자로_작성; 
     
    짥은 문법 
            SELECT * FROM 테이블명
            WHERE 조건식
            ORDER BY 열명  ASC 또는 DESC
            LIMIT 조회할행갯수;
*/
-- 실습5. member테이블에서 전체 행 데이터(레코드)를 중에서 3개의 행만 조회 
select * from member
limit 3;      --  3 은?    0, 3과 같은 의미 
		      --          설명 -> 0 index행 번호 위치의 행부터 3개의 행을 잘라서 조회해 옴
              
-- LIMIT 작성 문법              
-- 				LIMIT  조회할 행의 index위치번호, 몇개의 행을 조회 할 건지 행 갯수;

-- 실습6. member테이블에서 전체 행데이터들 중에서
--       데뷔일자가 빠른 순(asc)으로 회원정보 3건만 조회하려면?
--       order by 절과 limit 시작행_인덱스위치번호,  조회할 행의 갯수;
select * from member
order by debut_date asc
limit 0, 3;

 -- 실습7. member테이블에서 회원그룹평균키가 큰 순(desc)으로 정렬해서 조회하되,
--       정렬해서 조회한 결과 데이터들 중에서 
--       3 index위치 행의 레코드 부터 2개의 행(레코드)만 조회!
select * from member
order by height desc
limit 3, 2;

-- ------------------------------------------------------------------------------------
-- DISTINCT 예약어 : 조회할 열의 데이터들이 중복되면 중복된 데이터를 1개만 남기고 조회시키는 예약어.
--          요약   : 중복된 열의 데이터가 저장되어 있으면 하나로 조회하는 예약어.
/*
	작성문법
			 SELECT DISINCT 열명
             FROM 테이블명
             WHERE 조건식
             ORDER BY 열명 정렬방식의값
             LIMIT 행번호, 행갯수;
*/
-- 실습8. 모든 그룹회원의 사는 지역(addr열에 저장된 데이터들), 그룹이름 조회
select addr, mem_name from member;

-- 실습8-1. ORDER BY절을 사용해 같은 지역에 사는 주소들을 기준 오름차순 정렬해  사는지역과 그룹이름 조회
select addr, mem_name from member
order by addr ASC;

-- 실습8-2. DISITNCT 사용해서 열에 중복된 데이터를 하나로 통일해서 하나의 데이터만 조회 
select  distinct addr
from member
order by addr ASC;

-- --------------------------------------------------------------------------
/*
	GROUP BY 절 
    - GROUP BY절 은 데이터베이스에서 데이터를 그룹으로 묶는 데 사용되는 예약어
    - 예를 들어, 같은 날짜에 해당하는 데이터들을 하나의 그룹으로 묶어 관리 할수 있다.
    - GROUP BY절은 보통 SUM, COUNT, AVG 같은 집계 함수와 함께 사용 해야 합니다.
    - 예를 들어, 각 카테고리별로 판매량의 합계를 구할때 사용합니다.
    - 문법
			SELECT 열명1, 집계함수명(열명2)
            FROM 조회할테이블명
            GROUP BY 그룹으로묶을_같은데이터가_저장된_열명
            HAVING 조건식
            ORDER BY 정렬기준열명 정렬방식
            LIMIT 숫자;
            
-- 제공해 주는 집계함수들
-- SUM()  :  열명을 SUM(열명)로 지정하면 열에 저장된 데이터들을 합계를 하여 반환해 줍니다. 
-- AVG()  :  열명을 AVG(열명)로 지정하면 열에 저장된 데이터들의 평균을 구하여 반환해 줍니다.
-- MIN()  :  열명을 MIN(열명)로 지정하면 열에 저장된 데이터들 중 최소 작은 데이터를 반환해 줍니다.
-- MAX()  :  열명을 MAX(열명)로 지정하면 열에 저장된 데이터들 중 가장 큰 데이터를 반환해줍니다.
-- COUNT(*) : 행의 갯수를 세어서 숫자로 반환해주는 함수 
-- COUNT(DISTINCT)  : 행의 갯수를 셉니다.(중복된 데이터 1개만 인정) 

*/
select * from buy;
-- 실습9.
-- 'buy' 테이블에서 각 mem_id(회원 아이디)별로 총 구매 수량을 계산해서 
--  계산한 총 구매 수량과  각 회원그룹 아이디를 같이 조회

-- 순서1. 각 회원 그룹단위로 한번 상품 구매시 구매한 수량 조회 하기 위해 그룹 아이디 먼저 조회
select mem_id as '그룹아이디'
from buy;

-- 순서2. 각 회원 그룹아이디단위로 묶어서 한번만 조회된 그룹아이디로 표시 하되
--       (group by 그룹으로묶을_같은데이터가_저장된_열명) 을 이용해서 
--       그룹아이디 단위로 조회되게 묶어서 조회 시킴
--  
/* 
select mem_id as '그룹아이디' from buy;

로  조회 하면 아래와 같이 조회 결과 가 나온다.  
그런데 그룹 아이디가 중복 조회되어 나온다.
이유는 각 회원 그룹들은 상품 구매를 한번만 한것이 아니기 때문에 
여러 행의 정보중 그룹아이디 만 각각 조회되서 나온것이기때문에
만약  회원그룹 아이디 단위로  구매한 상품 가격들을 합쳐서  
구매한 총상품 구매 수량 구해서  회원 그룹 아이디별로 ~ 총구매 수량만 조회돼서 나오게 해야 한다면? 
group by mem_id; 를 끝에 작성해  
mem_id열에 세로 방향으로 저장된 아이디들을 하나의 회원그룹아이디 단위로 묶어서 하나만 조회되게 시켜야 
각 행의 각각 구매한 상품 수량을 합계한 총상품 구매수량 또한 같이 조회되서 나오게 할수 있을 것이다.
   
그룹아이디
APN
APN
APN
APN
BLK
BLK
BLK
GRL
MMU
MMU
MMU
MMU
*/
-- 순서3. group by mem_id; 를 끝에 작성해  
--       mem_id열에 세로 방향으로 저장된 아이디들을 하나의 그룹으로 묶어서 하나만 조회되게 시켜보자
select mem_id as '그룹아이디'
from buy
group by mem_id;

-- 순서4. 'buy' 테이블에서 각 mem_id(회원 아이디)별로 총 구매 수량을 계산해서 
--        계산한 총 구매 수량과  같이 조회 하기 위해 추가
--        이때 SUM이라는 집계함수를 작성 하여 amount열에 조회되는 모든 행 위치의 열값들을 추출해  
--        모두 + 합계 한  회원 그룹아이디별 총 구매 수량을 조회 화면에 같이 보여줄수 있음
select mem_id as '그룹아이디', sum(amount) as '총_구매수량'
from buy
group by mem_id;

-- 실습10.
-- buy테이블에서 조회하는데...
-- 그룹아이디별로 묶은 후 
-- 그룹아이디별로 구매한 상품들의 총 구매 금액을 계산하여
--   그룹아이디,         총구매수량,    					총구매_금액 을 조회하자
select mem_id,        sum(amount) as '총구매수량',    sum(amount * price) as '총구매 금액'
from buy
group by mem_id;

-- 실습11. 전체 회원그룹이 구매한 총 구매 수량의 평균을 구해서 조회된 결과를 보여주자
select avg(amount) as '전체 회원 그룹들이 구매한 상품 수량의 평균'
from buy;

-- 실습12. 각~ 회원그룹들(mem_id)이 한번 구매시 몇개의 상품을 각각 구매했는지 평균 구매 갯수(수량) 조회 
-- 참고. 각~ 회원그룹들을 식별할 유일한 고유값은 mem_id열에 저장된 그룹id를 그룹으로 묶어 주자
select mem_id as '회원그룹아이디', avg(amount) as '평균 구매 갯수'
from buy
group by mem_id;

-- 실습13. member테이블에 저장된 그룹회원의 전체 행의 갯수 조회
select count(*) as '전체 행 갯수' from member;

-- 실습13-1. member테이블에서 연락처(phone1,phone2열데 저장된 데이터들)가
--          저장되어 있는 그룹회원의 레코드(행) 갯수만! 조회
select count(phone1) '연락처가 있는 그룹 행의 수' from member;


