/*
  < JOIN ☆ >
  두 개 이상의 테이블을 연결하여 하나의 결과로 조회하는 것
  연결고리가 되는 컬럼을 통해 관계를 맺어줌
  
  - 오라클전용문법 / ANSI(표준)문법이 있음
*/

-- 동물의 이름, 종 이름 조회
-- ANIMAL -> ANIMAL_NAME
-- SPECIES -> SPECIES_NAME

SELECT ANIMAL_NAME, SPECIES_ID FROM ANIMAL;
SELECT SPECIES_ID, SPECIES_NAME FROM SPECIES;

--> 오라클 전용 구문
SELECT 
       ANIMAL_NAME,
   --  A.SPECIES_ID,
   --  S.SPECIES_ID,
       SPECIES_NAME
  FROM
       ANIMAL A,
       SPECIES S
 WHERE 
       A.SPECIES_ID = S.SPECIES_ID ;

SELECT 
       ANIMAL_NAME,
       SPECIES_NAME
  FROM 
       ANIMAL
  JOIN 
       SPECIES USING(SPECIES_ID);

-- EQUAL JOIN(등가조인) / INNER JOIN(내부조인)
-- 연결되는 컬럼의 값이 일치하는 행들만 조인해서 조회(일치하지않은 행은 결과에서 제외)

-- CARTESIAN PRODUCT(카테시안곱) -> 테이블끼리의 모든 행을 곱한 결과
-- 지구상에서 일어나선 안됨!!!

SELECT * FROM ZONE;
SELECT * FROM ANIMAL;

SELECT 
       ANIMAL_NAME,
       ZONE_NAME
  FROM
       ANIMAL
  JOIN
       ZONE USING(ZONE_ID);

SELECT 
       ANIMAL_NAME,
       ZONE_NAME
  FROM 
       ANIMAL A,
       ZONE Z 
 WHERE 
       A.ZONE_ID  = Z.ZONE_ID;


SELECT 
       ANIMAL_NAME,
       ZONE_NAME
  FROM
       ANIMAL A
  JOIN 
       ZONE Z ON(A.ZONE_ID = Z.ZONE_ID);


-- 동물이름, 종 이름, 구역명

SELECT 
       ANIMAL_NAME,
       SPECIES_NAME,
       ZONE_NAME
  FROM 
       ANIMAL
  JOIN
       SPECIES USING(SPECIES_ID)
  JOIN 
       ZONE USING(ZONE_ID);

SELECT ANIMAL_NAME, SPECIES_NAME    -- 실무에서 안씀
  FROM ANIMAL NATURAL JOIN SPECIES;

SELECT * FROM KEEPER;

-- 동물이름, 종이름, 구역명, 담당 사육사

SELECT 
       ANIMAL_NAME "이름",
       SPECIES_NAME "종",
       ZONE_NAME "구역",
       KEEPER_NAME "담당 사육사"
  FROM 
       ANIMAL
  JOIN 
       SPECIES USING(SPECIES_ID)
  JOIN 
       ZONE USING(ZONE_ID)
  JOIN 
       KEEPER USING(KEEPER_ID);
-- ANIMAL 테이블에서 KEEPER_ID 컬럼의 값이 NULL인 경우 조회가 안됨
-- INNER JOIN이므로 /동등한 것만/ 


------------------------ < 외부 조인(OUTER JOIN) > ----------------------------------

/*
 * 조인 조건에 만족하지 않는 행도 포함시켜 조회
 * LEFT OUTER JOIN  : 왼쪽 테이블의 모든 행 조회
 * RIGHT OUTER JOIN : 오른쪽 테이블의 모든 행 조회
 * FULL OUTER JOIN  : 양쪽 테이블의 모든 행 포함
 */

-- LEFT JOIN : ANIMAL_NAME, KEEPER_NAME 조회

SELECT 
       ANIMAL_NAME,
       KEEPER_NAME
  FROM  
       ANIMAL
  LEFT     
  JOIN
       KEEPER USING(KEEPER_ID); 
  
-- 오라클 전용
SELECT 
       ANIMAL_NAME,
       KEEPER_NAME
  FROM
       ANIMAL A ,
       KEEPER K 
 WHERE  
       A.KEEPER_ID(+) = K.KEEPER_ID;

SELECT * FROM KEEPER;

-- RIGHT JOIN
SELECT 
       ANIMAL_NAME,
       KEEPER_NAME
  FROM 
       ANIMAL A
 RIGHT
 OUTER 
  JOIN 
       KEEPER K ON (A.KEEPER_ID = K.KEEPER_ID);

-- FULL OUTER JOIN : 양쪽 모두 포함
SELECT 
       ANIMAL_NAME,
       KEEPER_NAME
  FROM 
       ANIMAL 
  FULL
  JOIN 
       KEEPER USING(KEEPER_ID);

-------------------------------------------------------------------------------
-- NON EQUAL JOIN (비등가조인)
-- (=) <- 이 아닌 범위 비교
-- 예) 체중 WEIGHT_KG BETWEEN MIN_WEIGHT AND MAX_WEIGHT
-- SELF JOIN
-- 테이블이 자기 자신과 조인해서 ResultSet을 만드는 경우

SELECT * FROM KEEPER;

--35마리의 동물 전체 정보 조회
-- 동물의 이름, 종이름, 분류, 구역명, 실내외여부, 사육사명(사육사 배정되지 않은 경우 미배정이라 출력)
-- 정렬은 ANIMAL_ID 오름차순

SELECT * FROM ZONE ;

SELECT 
       ANIMAL_ID "ID",
       ANIMAL_NAME "이름",
       SPECIES_NAME "종",
       SPECIES_CLASS "분류",
       ZONE_NAME "구역", 
       ZONE_TYPE "실내외",
       NVL(KEEPER_NAME, '미배정') "사육사"
  FROM
       ANIMAL
  JOIN
       SPECIES USING(SPECIES_ID)
  JOIN 
       ZONE USING(ZONE_ID)
  LEFT      
  JOIN
       KEEPER USING(KEEPER_ID)      
 ORDER
    BY
       ANIMAL_ID DESC;
       












