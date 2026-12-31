-- ------------------------------------------------------------------------
-- 연습문제
-- ------------------------------------------------------------------------

--  1번.  회원테이블에서 모든 회원의 ID와 그룹이름을 조회 해라.                
SELECT mem_id AS '회원ID' ,mem_name AS '그룹이름' FROM member;

--  2번.  회원테이블에서  그룹회원의 평균키가 167이상인 그룹회원의 모든 열의 정보 조회 해라.
SELECT * FROM member WHERE height >=167;

--  3번.  회원테이블에서  그룹인원수가 5명 이하인  그룹의 이름과 인원수 조회 해라.
SELECT mem_name AS '그룹이름', mem_number AS '인원수' FROM member WHERE mem_number <=5;

--  4번.  구매 테이블에서 가격이 100 이상인 구매한상품의 이름과 가격을 조회 해라.
SELECT prod_name AS '상품이름', price AS'가격' FROM buy WHERE price >=100;

--  5번.  회원 테이블에서 주소가 '경기'인 회원그룹의 모든 열정보를 조회 해라.
SELECT * FROM member WHERE addr = '경기';

--  6번.   구매 테이블에서 '패션' 분류의 상품 이름과 구매수량을 조회 해라.
SELECT mem_id AS '그룹이름', prod_name AS '상품이름', amount AS '구매수량' FROM buy WHERE group_name='패션';

-- 7번. 회원 테이블에서 '서울'에 사는 그룹회원 이름과 전화번호(국번,뒷번호 모두 포함)해서 조회해라.
SELECT mem_name '이름', CONCAT(phone1,phone2) '전화번호' FROM member WHERE addr='서울';
SELECT mem_name 이름, phone1 국번, phone2 지역번호 FROM member WHERE addr='서울';  -- CONCAT 아직 안배워서 답은 이거. 

-- 8번. 회원 테이블에서 그룹명이 '트와이스'인  그룹 회원의 모든 열정보 조회 해라 .
SELECT * FROM market_db.member WHERE mem_name='트와이스';

-- 9번. '블랙핑크'라는 이름을 가진 그룹회원이 구매한 모든 제품의 정보(모든열값)를 조회 하시오. 서브쿼리 사용!
SELECT * FROM market_db.buy WHERE mem_id = ( SELECT mem_id FROM market_db.member WHERE mem_name='블랙핑크');
# SELECT * FROM buy WHERE mem_id ="BLK";
# SELECT mem_id FROM member WHERE mem_name='블랙핑크';  서브쿼리로 사용
# 이거 두개를 합친거. STR INT 그런거 상관없음. 

--  10번. 회원 테이블에서 그룹 인원수가 8명인 그룹의 모든 열정보를 조회 하라.
SELECT * FROM member WHERE mem_number=8;

--  11번. 구매 테이블에서 구매한 상품이름에 '지갑'단어가 포함된 상품의 모든 열정보를 조회 하라 
SELECT * FROM market_db.buy WHERE prod_name LIKE '%지갑%';

--  12번. 회원 테이블에서 평균키가 165cm 이하인 그룹의 이름과 평균키를 조회 하라
SELECT mem_name AS '그룹이름', height AS '평균키' FROM market_db.member WHERE height <=165;

--  13번. 회원 테이블에서 '여자친구' 또는 '트와이스' 그룹이름가진 모든 열정보를 조회 하라
SELECT * FROM market_db.member WHERE mem_name IN ('여자친구','트와이스');

--  14번. 구매 테이블에서 구매한 제품 수량이 3이상인 상품의 이름과 가격을 조회하라 
SELECT prod_name AS '상품이름', price AS'가격' FROM market_db.buy WHERE amount >= 3;

--  15번. 회원 테이블에서 사는지역이 '강남'인 회원의 이름과 주소를 조회 하라 <=== 조회되지 않음 
SELECT mem_name AS '이름', addr AS'주소' FROM market_db.member WHERE addr='강남';

--  16번. 구매 테이블에서 '디지털' 분류의 상품 중 가격이 200이하인 구매한_상품의_이름을 조회 하라
SELECT prod_name AS '상품이름' FROM market_db.buy WHERE group_name = '디지털' AND price <= 200;

--  17번. 회원 테이블에서 그룹 평균키가 162cm이상인 그룹의 이름을 조회하라
SELECT * FROM market_db.member WHERE height >=162;

-- 18번. 구매 테이블에서 특정그룹('블랙핑크')의 구매 내역에서 
--       가격이 50이상인 구매한_상품의_모든열 정보 조회하라 (서브쿼리)
SELECT * FROM buy WHERE mem_id=(SELECT mem_id FROM member WHERE mem_name ='블랙핑크') AND price >=50;

# SELECT * FROM buy WHERE mem_id='BLK' AND price >=50;
# SELECT mem_id FROM member WHERE mem_name ='블랙핑크';
# 위 두개 합친거.. 

