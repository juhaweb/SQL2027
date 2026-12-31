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
            
            