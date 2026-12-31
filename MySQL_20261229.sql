-- 2026.12.29 

-- 데이터베이스 개체
/*
	개체(객체) ? 데이터로 표현하고자 하는 데이터베이스의 구성요소
    개체 종류 : 테이블, 인덱스, 뷰, 스토어드프로시저, 트리거, 함수, 커서 등...
*/

/*
	1. 인덱스 (index) 개체
    - 데이터베이스 테이블에 저장된 데이터의 검색 속도를 향상시키기 위한 개체
    
	- 인덱스 개체 만들기 문법
	CREATE INDEX 인덱스개체명 ON 테이블명(열명);
    
*/
-- 인덱스 개체를 사용하지 않고 member 테이블에 저장되어 있는 이름이 아이유인 한사람의 정보를 조회
SELECT *FROM shop_db.member WHERE member_name='아이유';

-- member테이블의 member_name열에 대해 빠른속도로 데이터를 조회 하기 위해 인덱스 개체를 생성하자. 
-- 인덱스 개체 생성할 때 보통 idx_ 붙임. 
CREATE INDEX idx_member_name on member(member_name); 

-- idx_member_name 인덱스개체 생성 후
-- member테이블에 저장되어 있는 이름이 아이유인 한사람의 정보를 조회 
SELECT * FROM shop_db.member WHERE member_name='아이유';


-- -------------------------------------------------------------------------------------------------------
/*
	2. 뷰 (VIEW) 개체
    - 가상의 테이블 (가짜 테이블)
    
    - 뷰(VIEW) 개체 생성 문법
    CREATE VIEW 생성할뷰명 AS SELECT * FROM 테이블명;
    
    테이블명을 사용하지 않고, 굳이 VIEW 명을 사용하여 조회한 이유
	1) member 테이블을 직접 조작하면 데이터가 변경되거나 삭제될 수 있어 보안에 좋지 않고
	   뷰 명으로 조회하면 member테이블을 직접 조작하지 않고 조회 하기 때문에 보안에 좋음. 
	2) 길이가 긴 SELECT SQL 문장을 간략하게 뷰 개체로 만들 수 있음. 
    
*/

-- member 테이블과 연결되는 회원 뷰 개체(member_view) 개체 생성
CREATE VIEW member_view AS SELECT * FROM shop_db.member;

-- member 테이블명이 아닌 회원 뷰 개체(member_view) 조회 
select * FROM member_view;


-- -------------------------------------------------------------------------------------------------------
/*
	3. 스토어드 프로시저 (Stored procedure) 개체
    - 여러 개의 SQL문을 하나로 묶어서 편리하게 사용 할 수 있는 MySQL에서 제공하는 프로그래밍 기능
	- 프로그램 코드를 묶어 놓은 함수와 같은 개체
    
	- 스토어드 프로시저 개체 생성 문법
	DELIMITER // 
    CREATE PROCEDURE 생성할 스토어드 프로시저 이름()
    BEGIN
		프로그래밍할 SQL 문장 1;
		프로그래밍할 SQL 문장 2;
    END //
    DELIMITER;    
    
        DELIMITER // ~ DELIMITER;는 스토어드 프로시저를 만들기 위해 사용하는 약속의 문법. 외우세요. 
*/


-- 회원 테이블(member)에 저장된 member_name열에 저장된 값이 '나훈아'인 행에 관한 모든 열 값을 조회.
-- 의미 : 이름이 '나훈아' 인 회원 정보를 조회
SELECT * FROM member WHERE member_name='나훈아';
-- 상품 테이블(product)에 저장된 product_name 열 값이 '삼각김밥'인 행에 관한 모든 열의 값을 조회.
-- 의미 : 제품명이 '삼각김밥'인 제품 정보를 조회
SELECT * FROM product WHERE product_name='삼각김밥';

# 참고 -> 매번 두 줄의 SQL을 입력해야하면 상당히 불편할 것이고 
#		 SQL의 문법을 잊어버리거나 오타를 입력할 수 있기 때문에 
#        두 줄의 SELECT SQL문을 하나로 묶어서 관리하는 스토어드프로시저 개체를 만들어 사용하자. 

-- 위 두 SELECT 문을 하나의 스토어드프로시저 개체로 만들어보자. 

DELIMITER //
CREATE PROCEDURE myProc() 
BEGIN
SELECT * FROM member WHERE member_name = '나훈아';
SELECT * FROM product WHERE product_name = '삼각김밥';
END //
DELIMITER ;

/*
바로 윗줄에서 만든 myProc 라는 이름의 스토어드프로시저 개체를 호출해서 실행하기 위한 문법
	CALL 스토어드프로시저명();
*/

CALL myProc();



