-- ------------------------------------------------
-- SELECT ~ FROM ~ WHERE
-- 예제 ) market_db를 사용합니다. 
-- ------------------------------------------------

# 주제 : SELECT * FROM 절 배우기 

/* 
	USE 문 ?
	- SELECT 문으로 테이블에 저장된 데이터를 조회하기 전에
	  먼저 사용할 데이터베이스를 선택할 때 작성하는 예약어. 
	- 작성 방법
		USE 데이터베이스명;
        
*/

# market_db 선택
USE market_db;

/*
	SELECT 문 ?
    - 특정 테이블에 저장되어 있는 행 데이터를 조회하여 가져올 때 사용되는 구문. 
	- 작성 방법
		SELECT	 조회할_데이터가_저장되어있는_열이름
        FROM	 조회할_데이터가_저장된_테이블이름
        WHERE	 조건값으로_사용될_데이터가_저장된_열이름 = 조건값
        GROUP BY 그룹으로_묶을_데이터들이_저장된_열이름
        HAVING	 조건식
        ORDER BY 정렬할_데이터가_저장된_열이름 ASC(오름차순) DESC(내림차순)
        LIMIT	 숫자. 몇개의 행을 볼건지
		;
  
	SELECT 전체 작성 문법 (짧게)
		SELECT 열이름 FROM 테이블이름 WHERE 조건열이름=조건값 GROUP BY 그룹열이름 HAVING 조건식 ORDER BY 열명 ASC or DESC LIMIT 숫자;
        
	SELECT 핵심 문법
		SELECT 열이름,열이름2,열이름3 FROM 테이블이름 WHERE 조건식; 
		SELECT * FROM market_db.member WHERE addr='서울';
        
*/

-- 실습0. member 테이블의 모든 열의 세로칸에 저장된 데이터를 조회.
SELECT mem_id,mem_name,mem_number,addr,phone1,phone2,height,debut_date FROM market_db.member;
	# SELECT -> 테이블에서 데이터를 조회해서 가져올 때 사용하는 예약어.
	#      * -> 조회해 올 데이터가 저장된 모든열을 의미하는 기호.
	#   FROM -> 테이블에서 데이터를 조회해 온다는 의미의 예약어.
	# member -> 조회할 데이터가 저장된 테이블명. 

SELECT * FROM market_db.member;
	# 풀어서 해석하면 member테이블에 저장된 모든 열의 데이터들을 조회해서 가져와라~라는 의미. 
    
-- 실습1. 회원테이블(member)에 그룹이름이 저장된 mem_name열의 데이터들만 조회. 
SELECT mem_name FROM market_db.member;

-- 실습2. 회원테이블(member)에 주소addr, 입사년도 debut_date, 그룹이름 mem_name 열의 데이터들만 조회.
SELECT addr,debut_date,mem_name FROM market_db.member;

-- 실습3. 회원테이블(member)에 조회할 열명 대신 별칭을 지어서 조회된 결과창에 보여주기 위해서는 .
SELECT addr as 주소,debut_date as "데뷔 일자",mem_name as 멤버이름 FROM market_db.member;
SELECT addr 주소,debut_date "데뷔 일자",mem_name 멤버이름 FROM market_db.member;  # as 생략가능

-- 실습4. 회원테이블(member)에서 회원그룹명(mem_name열에 저장된 데이터들)이 '블랙핑크'와 같은 행이 있는 모든 열의 데이터를 조회.
SELECT * FROM market_db.member WHERE mem_name='블랙핑크';
SELECT mem_id,mem_name,addr,height FROM market_db.member WHERE addr='서울';

-- 실습5. member 테이블에서 회원그룹인원들이 4명인 그룹의 모든 열의 데이터를 조회.
SELECT * FROM market_db.member WHERE mem_number=4;

-- 실습6. 관계(비교)연산자 <= >= > < ,논리연산자 AND OR 사용 (피연산자 = 계산하기위한 데이터)
--       member테이블에서 회원 그룹 평균키들 중에서 데이터가 162이상인 회원그룹 아이디, 그룹명 조회
SELECT mem_id,mem_name FROM market_db.member WHERE height >=162;
SELECT mem_name,height FROM market_db.member WHERE height >=165;
SELECT * FROM market_db.member WHERE height !=160 AND addr ='서울';
SELECT * FROM market_db.member WHERE height <=165 OR addr ='서울';
SELECT * FROM member WHERE height>=160 AND phone1=02 AND mem_number > 7;

-- 실습7. BETWEEN ~ AND  (현업에서 많이 사용합니다)
SELECT mem_name AS 그룹명, height AS 평균키, mem_number AS 그룹인원수 FROM market_db.member WHERE height BETWEEN 163 AND 165;
SELECT * FROM market_db.member WHERE height BETWEEN 161 AND 165;
SELECT * FROM market_db.member WHERE height >= 161 AND height <=165;  /* BETWEEN AND 안썼을 경우*/

-- 실습8. IN()
SELECT mem_name AS 그룹명, addr AS 주소 FROM market_db.member WHERE addr='경기' OR addr='전남' OR addr='경남'; /* IN을 안썼을 경우 */
SELECT mem_name, addr FROM market_db.member WHERE addr IN('경기','전남','경남');
SELECT * FROM market_db.member WHERE height IN(167,168);

-- 실습9 LIKE
SELECT * FROM market_db.member WHERE mem_name LIKE '__핑크';
SELECT * FROM market_db.member WHERE mem_name LIKE '우%';
SELECT * FROM market_db.member WHERE mem_name LIKE '%마%';
SELECT * FROM market_db.member WHERE mem_name LIKE '%친구';

-- 서브쿼리 
SELECT * FROM 조회할테이블명 WHERE 조건열명 > (서브쿼리); 
SELECT * FROM 조회할테이블명 WHERE 조건열명 > (SELECT * FROM 조회할테이블명 WHERE 조건열명 = 조건열과_비교할_값); 
# 실습 (서브쿼리:에이핑크 평균키)보다 큰 키를 가진 그룹명과 평균키를 조회.
SELECT mem_name, height FROM market_db.member WHERE height >(SELECT height FROM member WHERE mem_name='에이핑크');

