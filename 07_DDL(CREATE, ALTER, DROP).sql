/*
 * < DDL (Data Definition Language) >
 * 데이터 정의 언어
 * 객체(테이블, 사용자, 함수, 뷰, 시퀀스, 프로시저, 인덱스...)를
 * 생성(CREATE), 변경(ALTER), 삭제(DROP) 하는 구문
 * 
 * 주의 ) DDL은 자동 COMMIT 됨 + ROLLBACK 불가
 */

-- < CREATE TABLE >

-- SELECT * FROM DBA_USER;
/*
 * CREATE TABLE 테이블명(
 *    컬럼명 자료형(크기),
 *    컬럼명 자료형(크기),
 *    ...
 * );
 * 
 * < 자료형 >
 * - 문자자료형 / 숫자자료형 / 날짜자료형
 * - CHAR(크기) : 고정 길이 문자 (최대 2000byte)
 * - VARCHAR2(크기) : 가변 길이 문자 (최대 4000byte)                        영어
 * - NVARCHAR2(크기) : 가변 길이 문자 글자수로 체크 (최대 4000byte)             한글
 * -- CLOB, NCLOB : 대용량 텍스트를 저장해야한다.
 * - NUMBER : 숫자(정수/실수)
 * - DATE : 날짜
 * -- TIMESTAMP
 */

-- 진료기록 테이블 만들기

CREATE TABLE MEDICAL_RECORD(
	RECORD_ID CHAR(5),
	ANIMAL_NO CHAR(3),
	CHECK_DATE DATE,
	DOCTOR_NAME NVARCHAR2(21),
	TREATMENT NVARCHAR2(500)
);

SELECT * FROM MEDICAL_RECORD;

INSERT INTO MEDICAL_RECORD
VALUES ('R0001', 'A01', SYSDATE, '홍길동', '영양제투여');
-- NULL 값 기입가능, 식별자 중복가능, ANIMAL 테이블과 연동이 안됨

-----------------------------------------------------------------------------------------
-- < 제약조건 CONSTRAINT >

/*
 * 데이터의 무결성을 보장하기 위한 조건
 * 
 *  - NOT NULL : NULL 값을 허용하지 않음
 *  - UNIQUE : 중복값 허용하지 않음
 *  - CHECK : 지정한 조건에 맞는 값만 허용
 *  - PRIMARY KEY : 각 행을 식별하기 위한 식별컬럼(NOT NULL, UNIQUE)
 *  - FOREIGN KEY
 * 
 *  - 기본값은 제약조건아님
 *  - DEFAULT
 */

DROP TABLE MEDICAL_RECORD;

CREATE TABLE MEDICAL_RECORD(
	RECORD_ID CHAR(5) PRIMARY KEY,
	ANIMAL_ID CHAR(3) NOT NULL,
	CHECK_DATE DATE DEFAULT SYSDATE NOT NULL,
	SEVERITY CHAR(1), 
  --CONSTRAINT RECORD_UNIQUE UNIQUE(RECORD_ID),
	CONSTRAINT SEV_CH CHECK (SEVERITY IN ('H', 'M', 'L')),
  --PRIMARY KEY(RECORD_ID, ABC)	--복합키 좋아요, 구독, 즐겨찾기
	FOREIGN KEY (ANIMAL_ID) REFERENCES ANIMAL(ANIMAL_ID)
);
-- 심각하다 H, 걍 M, 별로안심각 L
INSERT
  INTO 
       MEDICAL_RECORD
VALUES 
       (
       'R0001',
       'A01',
       SYSDATE,
       'M'
       );

SELECT * FROM MEDICAL_RECORD;

INSERT
  INTO 
       MEDICAL_RECORD(RECORD_ID, ANIMAL_ID)
VALUES 
       (
       'R0002',
       'A01'
       );

INSERT
  INTO 
       MEDICAL_RECORD
VALUES 
       (
       'R0003',
       'A02',
       SYSDATE,
       'U'
       );

/*
 * 좋아요
 * 
 * 누가             홍길동
 * 무엇을            1번 게시글
 */

SELECT 
       RECORD_ID,
       ANIMAL_NAME
  FROM 
       MEDICAL_RECORD
  JOIN 
       ANIMAL USING(ANIMAL_ID);
       
----------------------------------------------------------------------------------------
-- < ALTER TABLE >

/*
 * 구조를 변경하는 구문
 * 
 * - 컬럼추가 : ALTER TABLE 테이블명 ADD (컬럼명 자료형);
 * - 컬럼수정 : ALTER TABLE 테이블명 MODIFY 컬럼명 자료형;
 * - 컬럼삭제 : ALTER TABLE 테이블명 DROP COLUMN 컬럼명;
 * - 컬럼명변경 : ALTER TABLE 테이블명 RENAME COLUMN 원래이름 TO 새이름;
 */
SELECT * FROM MEDICAL_RECORD;
ALTER TABLE MEDICAL_RECORD ADD COST NUMBER;
ALTER TABLE MEDICAL_RECORD MODIFY RECORD_ID CHAR(6);   -- 줄이는 거는 어려움
ALTER TABLE MEDICAL_RECORD RENAME COLUMN CHECK_DATE TO CK_DATE;
ALTER TABLE MEDICAL_RECORD DROP COLUMN COST;

-- 제약조건 삭제
ALTER TABLE MEDICAL_RECORD DROP CONSTRAINT SEV_CH;

-- 제약조건 추가
ALTER TABLE MEDICAL_RECORD 
ADD CONSTRAINT SEV_CK 
CHECK(SEVERITY IN ('H', 'M', 'L'));

--------------------------------------------------------------------------------------------
-- < DROP TABLE >

DROP TABLE MEDICAL_RECORD;
















