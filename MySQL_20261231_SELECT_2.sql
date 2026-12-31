-- ----------------------------------------------
-- 03-2 깊게 알아보는 SELECT (ORDER BY, GROUP BY)
-- ----------------------------------------------

/* ORDER BY 절
   - 최종 조회 시 어떤 특정 열의 값을 기준으로 해서 내림차순 또는 오름차순 정렬 조회하는 예약어
   - 문법
		SELECT * FROM 조회할테이블명
        WHERE 조건식
        ORDER BY 정렬할_데이터가_저장된_열명 ASC 또는 DESC;
	- 참고.
		ASC  -> ASCending의 약자로 오름차순 정렬을 의미
        DESC -> DESCending의 약자로 내림차순 정렬을 의미
       
*/

SELECT * FROM member;
SELECT * FROM buy;

# 실습1. 그룹 회원의 데뷔일자를 기준으로 오름차순하여 조회시 ORDER BY 절을 사용합니다.  
SELECT mem_name 그룹명, debut_date 데뷔일자 FROM market_db.member 
ORDER BY debut_date ASC;

# 실습2. 데뷔일자 데이터를 기준으로 내림 차순 정렬 조회시 ORDER BY 절을 사용합니다.
SELECT * FROM market_db.member
ORDER BY debut_date DESC;

# 실습3. ORDER BY 절과 WHERE 조건절 함께 사용하기 
# 그룹 평균키가 164 이상인 회원들의 평균키가 큰 순서부터 정렬. 
SELECT mem_name 그룹명, mem_id 아이디, height 평균키, debut_date 데뷔일자 FROM market_db.member 
WHERE height>=164
ORDER BY height DESC;

# 실습4. ORDER BY 절과 WHERE 조건절 함께 사용하기 2
# 그룹 평균키가 164이상 큰 순서대로 정렬하되, 같은 평균키를 가진 그룹들이 있을 경우 데뷔일자가 빠른순으로 정렬해서 조회. 
SELECT * FROM market_db.member
WHERE height >= 164
ORDER BY height DESC, debut_date ASC;    # ORDER BY 뒤에 WHERE 작성하면 안됨. 


/* LIMIT 예약어
   - 테이블에 저장된 전체행들 중에서 조회를 원하는 행의 개수를 정해서 조회할 때 사용하는 예약어. 
   - 가장 마지막줄에 적는다! 
   - 문법
	 SELECT * FROM 테이블명
     WHERE 조건식
     ORDER BY 열이름 ASC 또는 DESC;
     LIMIT 조회할 행의 개수;        						
	
    - LIMIT 조회할 행의 index 위치 번호, 조회할 행 개수;
*/

#실습 5. member 테이블에서 전체 행 데이터(레코드)중에서 3개의 행만 조회. 
SELECT * FROM market_db.member LIMIT 3;     # ~3까지만 조회. LIMIT 0,3와 동일.
											# 0 index행 부터 3개의 행을 잘라서 조회해줌. 

#실습 6. member테이블에서 전체 행 , 데뷔일자가 빠른순 ASC으로 회원정보 3건만 조회하려면? 
SELECT * FROM market_db.member ORDER BY debut_date ASC LIMIT 3;

#실습 7. member 테이블에서 평균키가 큰 순으로 정렬,  조회한 데이터 중에서 3 index 위치 행의 레코드부터 2개의 행만 조회. 
SELECT * FROM market_db.member ORDER BY height DESC;
SELECT * FROM market_db.member ORDER BY height DESC LIMIT 3,2;

/* DISTINCT 예약어
	- 조회할 열의 데이터들이 중복될 경우, 중복된 데이터를 1개로 조회하는 예약어. 
    - 문법
		SELECT DISTINCT 열명
        FROM 테이블명
        WHERE 조건식
        ORDER BY 열명 ASC / DESC 
		LIMIT 조회할 행 개수;
*/        
          
# 실습 8. 
-- 모든 그룹회원이 사는 지역(addr), 그룹이름 조회 
SELECT addr '지역 (addr)', mem_name '그룹이름 (mem_name)' FROM market_db.member;
-- ORDER BY 절을 사용해 같은 지역에 사는 주소들을 기준하여 오름차순 정렬. 사는지역과 그룹이름 조회. 
SELECT addr 지역, mem_name 그룹이름 FROM market_db.member ORDER BY addr ASC ;
-- DISTINCT 를 이용해 열의 중복된 데이터를 하나로 통일해서 하나의 데이터만 조회
SELECT DISTINCT addr 지역
FROM market_db.member
ORDER BY addr ASC;


-- --------------------------------------------------------------------------
/*	GROUP BY 절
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

SELECT mem_id, amount 개수 FROM buy ORDER BY mem_id ASC;
SELECT mem_id, SUM(amount) 개수 FROM buy GROUP BY mem_id;  #집계함수랑 GROUP BY 는 같이 사용해야함
SELECT SUM(amount) 개수 FROM buy;  #집계함수 사용

#실습 9.
-- buy 테이블에서 각 mem_id(회원아이디)별로 총 구매 수량을 계산해서
-- 계산한 총 구매 수량과 각 회원그룹 아이디를 같이 조회. 
-- 순서1. 회원 그룹단위로, 한번 상품 구매시 구매수량 조회. 
SELECT mem_id AS 그룹아이디, amount AS 구매수량 FROM market_db.buy ORDER BY mem_id;
SELECT mem_id 그룹아이디, SUM(amount) 구매수량합계 FROM buy GROUP BY mem_id;


-- 순서2. 
SELECT mem_id as 그룹아이디 FROM buy GROUP BY mem_id;
-- 순서 3. GROUP BY mem_id 를 끝에 작성해 mem_id 열에 세로 방향으로 저장된 아이디들을, 하나의 그룹으로 묶어서 , 하나만 조회되게




SELECT mem_id 아이디, SUM(price*amount) 총구매금액 
FROM market_db.buy
GROUP BY mem_id 
HAVING SUM(price*amount) > 1000
ORDER BY SUM(price*amount) DESC;