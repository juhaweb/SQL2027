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




                                            