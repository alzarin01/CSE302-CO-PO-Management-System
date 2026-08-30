create or replace TRIGGER TRG_ASSESMENT_PK
BEFORE INSERT ON ASSESMENT
FOR EACH ROW
BEGIN
  IF :NEW.ASSESMENT_ID IS NULL THEN
    SELECT 'ASM_' || SEQ_ASSESMENT.NEXTVAL INTO :NEW.ASSESMENT_ID FROM dual;
  END IF;
END;


create or replace TRIGGER TRG_ASSES_ITEM_CO_PK
BEFORE INSERT ON ASSES_ITEM_CO
FOR EACH ROW
BEGIN
  IF :NEW.A_ITEM_CO_ID IS NULL THEN
    SELECT 'AICO_' || SEQ_ASSES_ITEM_CO.NEXTVAL INTO :NEW.A_ITEM_CO_ID FROM dual;
  END IF;
END;

create or replace TRIGGER TRG_ASSES_ITEM_CO_WEIGHT
FOR INSERT OR UPDATE ON ASSES_ITEM_CO
COMPOUND TRIGGER

  TYPE item_tab IS TABLE OF ASSES_ITEM_CO.ITEM_ID%TYPE INDEX BY PLS_INTEGER;
  TYPE course_tab IS TABLE OF ASSES_ITEM_CO.COURSE_ID%TYPE INDEX BY PLS_INTEGER;

  v_items item_tab;
  v_courses course_tab;
  v_idx PLS_INTEGER := 0;

  BEFORE EACH ROW IS
  BEGIN
    v_idx := v_idx + 1;
    v_items(v_idx) := :NEW.ITEM_ID;
    v_courses(v_idx) := :NEW.COURSE_ID;
  END BEFORE EACH ROW;

  AFTER STATEMENT IS
    v_sum NUMBER;
  BEGIN
    FOR i IN 1 .. v_items.COUNT LOOP
      SELECT NVL(SUM(WEIGHT_TO_CO),0)
      INTO v_sum
      FROM ASSES_ITEM_CO
      WHERE ITEM_ID = v_items(i)
        AND COURSE_ID = v_courses(i);

      IF v_sum > 1 THEN
        RAISE_APPLICATION_ERROR(-20003, 
          'Total weight_to_co for item ' || v_items(i) || 
          ' in course ' || v_courses(i) || ' cannot exceed 1.');
      END IF;
    END LOOP;
  END AFTER STATEMENT;

END TRG_ASSES_ITEM_CO_WEIGHT;



create or replace TRIGGER TRG_ASSES_ITEM_PK
BEFORE INSERT ON ASSES_ITEM
FOR EACH ROW
BEGIN
  IF :NEW.ITEM_ID IS NULL THEN
    SELECT 'AI_' || SEQ_ASSES_ITEM.NEXTVAL INTO :NEW.ITEM_ID FROM dual;
  END IF;
END;


create or replace TRIGGER TRG_ASSES_ITEM_WEIGHT
FOR INSERT OR UPDATE ON ASSES_ITEM
COMPOUND TRIGGER

AFTER EACH ROW IS
BEGIN
  NULL; -- row-level block খালি রাখা হয়েছে
END AFTER EACH ROW;

AFTER STATEMENT IS
  v_sum NUMBER;
BEGIN
  FOR rec IN (SELECT DISTINCT ASSESMENT_ID FROM ASSES_ITEM) LOOP
    SELECT SUM(ITEM_WEIGHT) INTO v_sum
    FROM ASSES_ITEM
    WHERE ASSESMENT_ID = rec.ASSESMENT_ID;

    IF v_sum > 1 THEN
      RAISE_APPLICATION_ERROR(-20002,
        'Total item weight for assessment ' || rec.ASSESMENT_ID || ' exceeds 1.');
    END IF;
  END LOOP;
END AFTER STATEMENT;

END TRG_ASSES_ITEM_WEIGHT;


create or replace TRIGGER TRG_ASSES_WEIGHT_CHECK
FOR INSERT OR UPDATE ON ASSESMENT
COMPOUND TRIGGER

  -- Row-level: no action needed
  AFTER EACH ROW IS
  BEGIN
    NULL;
  END AFTER EACH ROW;

  -- Statement-level: check total weight after insert/update
  AFTER STATEMENT IS
    v_sum NUMBER;
  BEGIN
    -- Calculate the sum of WEIGHT_IN_COURSE in the table
    SELECT NVL(SUM(WEIGHT_IN_COURSE), 0)
    INTO v_sum
    FROM ASSESMENT;

    -- If total weight >= 1, stop further insertion
    IF v_sum > 1 THEN
      RAISE_APPLICATION_ERROR(-20001, 
        'Total WEIGHT_IN_COURSE in ASSESMENT exceeds 1. Cannot insert/update more rows.');
    END IF;
  END AFTER STATEMENT;

END TRG_ASSES_WEIGHT_CHECK;


create or replace TRIGGER trg_course_biu
BEFORE INSERT OR UPDATE ON course
FOR EACH ROW
BEGIN
  IF :NEW.title IS NULL OR LENGTH(TRIM(:NEW.title)) = 0 THEN
    RAISE_APPLICATION_ERROR(-20120,'course title required');
  END IF;
  IF :NEW.credits IS NULL OR :NEW.credits <= 0 THEN
    RAISE_APPLICATION_ERROR(-20121,'credits must be > 0');
  END IF;
END;


create or replace TRIGGER trg_co_biu
BEFORE INSERT OR UPDATE ON co
FOR EACH ROW
BEGIN
  IF :NEW.description IS NULL OR LENGTH(TRIM(:NEW.description))=0 THEN
    RAISE_APPLICATION_ERROR(-20140,'co.description required');
  END IF;
END;


create or replace TRIGGER TRG_CO_PO_MAP_PK
BEFORE INSERT ON CO_PO_MAP
FOR EACH ROW
BEGIN
  IF :NEW.CO_PO_MAP_ID IS NULL THEN
    SELECT 'CPM_' || SEQ_CO_PO_MAP.NEXTVAL INTO :NEW.CO_PO_MAP_ID FROM dual;
  END IF;
END;


create or replace TRIGGER TRG_CO_PO_MAP_WEIGHT
FOR INSERT OR UPDATE ON CO_PO_MAP
COMPOUND TRIGGER
  TYPE weight_tab IS TABLE OF CO_PO_MAP.WEIGHT%TYPE INDEX BY PLS_INTEGER;
  weights weight_tab;
  course_id VARCHAR2(10);
BEFORE STATEMENT IS
BEGIN
  NULL;
END BEFORE STATEMENT;

AFTER EACH ROW IS
BEGIN
  NULL;  -- we don't do query here
END AFTER EACH ROW;

AFTER STATEMENT IS
  v_sum NUMBER;
BEGIN
  FOR rec IN (SELECT DISTINCT COURSE_ID FROM CO_PO_MAP) LOOP
    SELECT SUM(WEIGHT) INTO v_sum
    FROM CO_PO_MAP
    WHERE COURSE_ID = rec.COURSE_ID;

    IF v_sum > 1 THEN
      RAISE_APPLICATION_ERROR(-20001, 'Total CO_PO_Map weight for a course cannot exceed 1.');
    END IF;
  END LOOP;
END AFTER STATEMENT;
END TRG_CO_PO_MAP_WEIGHT;



create or replace TRIGGER trg_department_biu
BEFORE INSERT OR UPDATE ON department
FOR EACH ROW
BEGIN
  IF :NEW.dept_name IS NULL OR LENGTH(TRIM(:NEW.dept_name)) = 0 THEN
    RAISE_APPLICATION_ERROR(-20100,'dept_name cannot be null or empty');
  END IF;
  IF LENGTH(:NEW.dept_name) > 15 THEN
    RAISE_APPLICATION_ERROR(-20101,'dept_name must be <= 15 chars');
  END IF;
END;


create or replace TRIGGER trg_enrollment_bi
BEFORE INSERT ON enrollment
FOR EACH ROW
DECLARE
    v_course_id section.course_id%TYPE;
    vcount      NUMBER;
BEGIN

    IF :NEW.enrollment_id IS NULL THEN
        :NEW.enrollment_id := seq_enrollment.NEXTVAL;
    END IF;

  
    SELECT course_id 
      INTO v_course_id 
      FROM section 
     WHERE section_id = :NEW.section_id;

    SELECT COUNT(*) 
      INTO vcount
      FROM enrollment e
      JOIN section s ON e.section_id = s.section_id
     WHERE e.student_id = :NEW.student_id
       AND s.course_id = v_course_id;

   
    IF vcount > 0 THEN
        RAISE_APPLICATION_ERROR(-20241, 'Student already enrolled in another section of this course');
    END IF;
END;


create or replace TRIGGER trg_enrollment_COURSE_bi
BEFORE INSERT ON enrollment
FOR EACH ROW
DECLARE
  v_course_id VARCHAR2(15);
BEGIN
  -- If course_id is not provided, get it from the section
  IF :NEW.course_id IS NULL THEN
    SELECT course_id
    INTO v_course_id
    FROM section
    WHERE section_id = :NEW.section_id;

    :NEW.course_id := v_course_id;
  END IF;
END;


create or replace TRIGGER TRG_GRADESCALE_INTERVAL
BEFORE INSERT OR UPDATE ON GRADESCALE
FOR EACH ROW
DECLARE
  v_count NUMBER;
BEGIN
  -- Overlap check with existing intervals
  SELECT COUNT(*)
  INTO v_count
  FROM GRADESCALE
  WHERE GRADE_SCALE_ID != NVL(:NEW.GRADE_SCALE_ID,'X')
    AND (
      (:NEW.MARKS_MIN BETWEEN MARKS_MIN AND MARKS_MAX) OR
      (:NEW.MARKS_MAX BETWEEN MARKS_MIN AND MARKS_MAX) OR
      (MARKS_MIN BETWEEN :NEW.MARKS_MIN AND :NEW.MARKS_MAX) OR
      (MARKS_MAX BETWEEN :NEW.MARKS_MIN AND :NEW.MARKS_MAX)
    );

  IF v_count > 0 THEN
    RAISE_APPLICATION_ERROR(-20020, 'GradeScale ranges cannot overlap.');
  END IF;

  -- Range validation
  IF :NEW.MARKS_MIN < 0 OR :NEW.MARKS_MAX > 100 THEN
    RAISE_APPLICATION_ERROR(-20021, 'GradeScale must be within 0–100.');
  END IF;

  -- Consistency check
  IF :NEW.MARKS_MIN >= :NEW.MARKS_MAX THEN
    RAISE_APPLICATION_ERROR(-20022, 'GradeScale MIN must be less than MAX.');
  END IF;
END;


create or replace TRIGGER TRG_GRADESCALE_PK
BEFORE INSERT ON GRADESCALE
FOR EACH ROW
BEGIN
  IF :NEW.GRADE_SCALE_ID IS NULL THEN
    -- Use letter grade to generate ID
    :NEW.GRADE_SCALE_ID := 'GS-' || :NEW.LETTER_GRADE;
  END IF;
END;


create or replace TRIGGER trg_instructor_biu
BEFORE INSERT OR UPDATE ON instructor
FOR EACH ROW
DECLARE
    v_next_num NUMBER;
BEGIN
    -- Validate instructor_name
    IF :NEW.instructor_name IS NULL OR LENGTH(TRIM(:NEW.instructor_name)) = 0 THEN
        RAISE_APPLICATION_ERROR(-20190, 'instructor_name required');
    END IF;

    -- Validate instructor_email
    IF INSTR(:NEW.instructor_email, '@') = 0 THEN
        RAISE_APPLICATION_ERROR(-20191, 'instructor_email must contain @');
    END IF;

    -- Auto-generate INSTRUCTOR_ID if NULL
    IF :NEW.instructor_id IS NULL THEN
        SELECT NVL(MAX(TO_NUMBER(SUBSTR(instructor_id, 4))), 0) + 1
        INTO v_next_num
        FROM instructor;

        :NEW.instructor_id := 'INS' || LPAD(v_next_num, 3, '0');
    END IF;
END;



create or replace TRIGGER trg_po_biu
BEFORE INSERT OR UPDATE ON po
FOR EACH ROW
BEGIN
  IF :NEW.short_description IS NULL OR LENGTH(TRIM(:NEW.short_description)) = 0 THEN
    RAISE_APPLICATION_ERROR(-20130,'short_description required');
  END IF;
END;


create or replace TRIGGER trg_program_biu
BEFORE INSERT OR UPDATE ON program
FOR EACH ROW
BEGIN
  IF :NEW.program_name IS NULL OR LENGTH(TRIM(:NEW.program_name)) = 0 THEN
    RAISE_APPLICATION_ERROR(-20110,'program_name cannot be null');
  END IF;
  IF LENGTH(:NEW.program_name) > 20 THEN
    RAISE_APPLICATION_ERROR(-20111,'program_name <= 20 chars');
  END IF;
END;


create or replace TRIGGER trg_section_bi
BEFORE INSERT ON section
FOR EACH ROW
BEGIN
  IF :NEW.section_id IS NULL THEN
    :NEW.section_id := 'SEC' || TO_CHAR(seq_section.NEXTVAL);
  END IF;
  IF :NEW.section_number IS NULL OR :NEW.section_number <= 0 THEN
    RAISE_APPLICATION_ERROR(-20180,'section_number must be > 0');
  END IF;
END;


create or replace TRIGGER trg_semester_biu
BEFORE INSERT OR UPDATE ON semester
FOR EACH ROW
BEGIN
  IF :NEW.start_date IS NOT NULL AND :NEW.end_date IS NOT NULL THEN
    IF :NEW.start_date >= :NEW.end_date THEN
      RAISE_APPLICATION_ERROR(-20170,'start_date must be before end_date');
    END IF;
  END IF;
  IF :NEW.year IS NULL OR :NEW.year < 2000 THEN
    RAISE_APPLICATION_ERROR(-20171,'year must be >=2000');
  END IF;
END;


create or replace TRIGGER TRG_STUDENTMARK_RAW_VALID
BEFORE INSERT OR UPDATE ON STUDENT_MARK
FOR EACH ROW
DECLARE
    v_max_mark NUMBER;
BEGIN
    -- Get the max mark for this assessment item
    SELECT ASSESMENTITEM_MAX_MARK
    INTO v_max_mark
    FROM ASSES_ITEM
    WHERE ITEM_ID = :NEW.ITEM_ID
      AND ASSESMENT_ID = :NEW.ASSESMENT_ID;

    -- Check RAW_MARK
    IF :NEW.RAW_MARK < 0 OR :NEW.RAW_MARK > v_max_mark THEN
        RAISE_APPLICATION_ERROR(
            -20050, 
            'RAW_MARK must be between 0 and ASSESMENTITEM_MAX_MARK (' || v_max_mark || ').'
        );
    END IF;
END;




create or replace TRIGGER trg_student_biu
BEFORE INSERT OR UPDATE ON student
FOR EACH ROW
DECLARE
  v_num NUMBER;
BEGIN
  -- Auto-generate student_id if not provided
  IF :NEW.student_id IS NULL THEN
    -- Extract number from last ID and increment
    SELECT NVL(MAX(TO_NUMBER(SUBSTR(student_id,4))), 0) + 1
      INTO v_num
      FROM student;

    :NEW.student_id := 'STU' || LPAD(v_num, 3, '0');
  END IF;

  -- Validation
  IF :NEW.student_name IS NULL OR LENGTH(TRIM(:NEW.student_name)) = 0 THEN
    RAISE_APPLICATION_ERROR(-20200,'student_name required');
  END IF;

  IF INSTR(:NEW.student_email,'@') = 0 THEN
    RAISE_APPLICATION_ERROR(-20201,'student_email must contain @');
  END IF;
END;


create or replace TRIGGER TRG_STUDENT_MARK_PK
BEFORE INSERT ON STUDENT_MARK
FOR EACH ROW
BEGIN
  IF :NEW.STUDENT_MARK_ID IS NULL THEN
    SELECT SEQ_STUDENT_MARK.NEXTVAL INTO :NEW.STUDENT_MARK_ID FROM dual;
  END IF;
END;


create or replace TRIGGER trg_teaches_bi
BEFORE INSERT ON teaches
FOR EACH ROW
DECLARE vcount NUMBER;
BEGIN
  IF :NEW.t_id IS NULL THEN
    :NEW.t_id := seq_teaches.NEXTVAL;
  END IF;

  SELECT COUNT(*) INTO vcount FROM teaches
   WHERE section_id = :NEW.section_id AND instructor_id = :NEW.instructor_id;

  IF vcount > 0 THEN
    RAISE_APPLICATION_ERROR(-20250,'This instructor already assigned to the section');
  END IF;
END;