

INSERT INTO course VALUES('CSE101','Intro CS',3);
INSERT INTO course VALUES('CSE102','DataStruct',3);
INSERT INTO course VALUES('CSE103','Algorithms',3);
INSERT INTO course VALUES('CSE104','DBMS',3);
INSERT INTO course VALUES('CSE105','OS',3);
INSERT INTO course VALUES('EEE101','Circuits',3);
INSERT INTO course VALUES('ME101','Statics',3);
INSERT INTO course VALUES('CE101','Surveying',3);
INSERT INTO course VALUES('BUS101','Accounting',3);
INSERT INTO course VALUES('MTH101','Calculus',3);
INSERT INTO course VALUES('PHY101','Mechanics',3);
INSERT INTO course VALUES('CHM101','OrganicChem',3);
INSERT INTO course VALUES('BIO101','CellBio',3);
INSERT INTO course VALUES('ARC101','DesignFund',3);
INSERT INTO course VALUES('ECO101','MicroEcon',3);
INSERT INTO course VALUES('ENG101','AcademicEng',3);
INSERT INTO course VALUES('LAW101','IntroLaw',3);
INSERT INTO course VALUES('EDU101','TeachingMeth',3);
INSERT INTO course VALUES('DES101','Design101',3);
INSERT INTO course VALUES('JOU101','MassComm',3);
INSERT INTO course VALUES ('CSE495', 'IT Project Management & Entrepreneurship', 3);
INSERT INTO course VALUES ('CSE103', 'Structured Programming', 3);
INSERT INTO course VALUES ('CSE345', 'Digital Logic Design', 3);


INSERT INTO po VALUES('PO2', 'Identify, formulate, review research literature, and analyze complex engineering problems reaching substantiated conclusions using first principles of mathematics, natural sciences, and engineering sciences.', 'Problem Analysis', 1);
INSERT INTO po VALUES('PO3', 'Design solutions for complex engineering problems and design system components or processes that meet the specified needs with appropriate consideration for the public health and safety, and the cultural, societal, and environmental considerations.', 'Design/Development of Solutions', 1);
INSERT INTO po VALUES('PO4', 'Use research-based knowledge and research methods including design of experiments, analysis and interpretation of data, and synthesis of the information to provide valid conclusions.', 'Conduct Investigations of Complex Problems', 1);
INSERT INTO po VALUES('PO5', 'Create, select, and apply appropriate techniques, resources, and modern engineering and IT tools including prediction and modeling to complex engineering activities with an understanding of the limitations.', 'Modern Tool Usage', 1);
INSERT INTO po VALUES('PO6', 'Apply reasoning informed by the contextual knowledge to assess societal, health, safety, legal and cultural issues and the consequent responsibilities relevant to the professional engineering practice.', 'The Engineer and Society', 1);
INSERT INTO po VALUES('PO7', 'Understand the impact of the professional engineering solutions in societal and environmental contexts, and demonstrate the knowledge of, and need for sustainable development.', 'Environment and Sustainability', 1);
INSERT INTO po VALUES('PO8', 'Apply ethical principles and commit to professional ethics and responsibilities and norms of the engineering practice.', 'Ethics', 1);
INSERT INTO po VALUES('PO9', 'Function effectively as an individual, and as a member or leader in diverse teams, and in multidisciplinary settings.', 'Individual and Team Work', 1);
INSERT INTO po VALUES('PO10', 'Communicate effectively on complex engineering activities with the engineering community and with society at large, such as, being able to comprehend and write effective reports and design documentation, make effective presentations, and give and receive clear instructions.', 'Communication', 1);
INSERT INTO po VALUES('PO11', 'Demonstrate knowledge and understanding of the engineering and management principles and apply these to one’s own work, as a member and leader in a team, to manage projects and in multidisciplinary environments.', 'Project Management and Finance', 1);
INSERT INTO po VALUES('PO12', 'Recognize the need for, and have the preparation and ability to engage in independent and life-long learning in the broadest context of technological change.', 'Life-long Learning', 1);
-- English Department POs
INSERT INTO po VALUES('PO1', 'Students will demonstrate an understanding of critical terms, theoretical concepts, and interpretative strategies associated with the study of the English language and its literature.', 'Critical Strategies', 12);
INSERT INTO po VALUES('PO2', 'Students will identify and negotiate the ideologies and core cultural beliefs present in multiple rhetorical and aesthetic genres and forms.', 'Cultural and Ideological Awareness', 12);
INSERT INTO po VALUES('PO3', 'Students will enhance their understanding of texts, literary history, and research methods through varying collaborative activities.', 'Collaborative Learning', 12);
INSERT INTO po VALUES('PO4', 'Students will demonstrate competence conducting advanced research, learning to produce scholarly writing for potential publication and/or formal presentation that exhibits sound rhetorical structure and source integration.', 'Research & Information Literacy', 12);
INSERT INTO po VALUES('PO5', 'Students will cultivate an understanding of language usage that prepares them for employment in fields that attach importance to sophisticated writing and critical thinking skills.', 'Professional Development', 12);



-- CSE495 IT Project Management and Entrepreneurship
INSERT INTO co VALUES('CO1', 'Investigate complex computer science and engineering problems and apply the basic concepts of planning, resources allocation, risk assessment, execution and improvement for managing IT/Engineering projects.', 'PO4', 'CSE495');
INSERT INTO co VALUES('CO2', 'Evaluate the sustainability and understand the impacts of the IT projects and ventures in societal and environmental contexts for selecting appropriate solutions of complex engineering problems.', 'PO7', 'CSE495');
INSERT INTO co VALUES('CO3', 'Create innovative venture ideas in IT and evaluate feasibility and pitch venture ideas for becoming a successful entrepreneur.', 'PO4', 'CSE495');
INSERT INTO co VALUES('CO4', 'Develop and execute a viable business model from venture ideas applying engineering management principles and economic decision-making for managing IT projects and ventures in multidisciplinary environments.', 'PO11', 'CSE495');
INSERT INTO co VALUES('CO5', 'Use modern tools for Managing IT projects and develop business ideas for becoming a successful IT entrepreneur.', 'PO5', 'CSE495');
INSERT INTO co VALUES('CO6', 'Apply and follow ethical principles and commit to professional ethics and responsibilities and norms of computer science and engineering practice for Managing IT projects and becoming a successful entrepreneur.', 'PO8', 'CSE495');
INSERT INTO co VALUES('CO7', 'Develop skills, combine concepts, and write reports to solve a problem as an individual, and as a member or a leader in diverse teams and in multi- disciplinary settings, for managing IT ventures.', 'PO9', 'CSE495');

-- CSE103 Structured Programming
INSERT INTO co VALUES('CO1', 'Understand and apply the fundamentals of programming, basics of elementary programming, and different control statements in the target language.', 'PO1', 'CSE103');
INSERT INTO co VALUES('CO2', 'Understand and apply the different types of arrays and functions for implementing structured programs.', 'PO1', 'CSE103');
INSERT INTO co VALUES('CO3', 'Understand different data structures like pointers, structures, unions, user defined data types, and dynamic memory for implementing structured programs.', 'PO1', 'CSE103');
INSERT INTO co VALUES('CO4', 'Demonstrate skills to choose appropriate language constructs and data structures to design, build and test realistic, complex application.', 'PO1', 'CSE103');

-- CSE345 Digital Logic Design
INSERT INTO co VALUES('CO1', 'Interpret and apply binary number system and Boolean algebra for design and analysis of combinational and sequential digital circuits.', 'PO1', 'CSE345');
INSERT INTO co VALUES('CO2', 'Analyze combinational and sequential circuits for determining output behavior of digital circuits.', 'PO2', 'CSE345');
INSERT INTO co VALUES('CO3', 'Apply Boolean algebraic and state transition techniques; and design combinational and sequential circuits for constructing practical digital circuits.', 'PO3', 'CSE345');
INSERT INTO co VALUES('CO4', 'Use analytical, software, and hardware tools and techniques; design circuits; perform and demonstrate skills; and write report for constructing and testing practical digital circuits.', 'PO3', 'CSE345');


-- CSE495
INSERT INTO co_po_map (weight, course_id, po_id) VALUES('0.8', 'CSE495', 'PO4');
INSERT INTO co_po_map (weight, course_id, po_id) VALUES('0.6', 'CSE495', 'PO7');
INSERT INTO co_po_map (weight, course_id, po_id) VALUES('0.7', 'CSE495', 'PO11');
INSERT INTO co_po_map (weight, course_id, po_id) VALUES('0.5', 'CSE495', 'PO5');
INSERT INTO co_po_map (weight, course_id, po_id) VALUES('0.6', 'CSE495', 'PO8');
INSERT INTO co_po_map (weight, course_id, po_id) VALUES('0.7', 'CSE495', 'PO9');

-- CSE103
INSERT INTO co_po_map (weight, course_id, po_id) VALUES('0.9', 'CSE103', 'PO1');

-- CSE345
INSERT INTO co_po_map (weight, course_id, po_id) VALUES('0.9', 'CSE345', 'PO1');
INSERT INTO co_po_map (weight, course_id, po_id) VALUES('0.8', 'CSE345', 'PO2');
INSERT INTO co_po_map (weight, course_id, po_id) VALUES('0.85', 'CSE345', 'PO3');


INSERT INTO gradescale VALUES('GS_A','A',80,100,'4.0');
INSERT INTO gradescale VALUES('GS_A-','A-',75,79.99,'3.7');
INSERT INTO gradescale VALUES('GS_B+','B+',70,74.99,'3.3');
INSERT INTO gradescale VALUES('GS_B','B',65,69.99,'3.0');
INSERT INTO gradescale VALUES('GS_B-','B-',60,64.99,'2.7');
INSERT INTO gradescale VALUES('GS_C+','C+',55,59.99,'2.3');
INSERT INTO gradescale VALUES('GS_C','C',50,54.99,'2.0');
INSERT INTO gradescale VALUES('GS_D','D',40,49.99,'1.0');
INSERT INTO gradescale VALUES('GS_F','F',0,39.99,'0.0');
INSERT INTO gradescale VALUES('GS_A+','A+',90,100,'4.0');
INSERT INTO gradescale VALUES('GS_C-','C-',45,49.99,'1.7');
INSERT INTO gradescale VALUES('GS_D+','D+',48,49.99,'1.3');
INSERT INTO gradescale VALUES('GS_E','E',35,39.99,'0.7');
INSERT INTO gradescale VALUES('GS_PASS','P',50,100,'PASS');
INSERT INTO gradescale VALUES('GS_FAIL','F-',0,34.99,'0.0');
INSERT INTO gradescale VALUES('GS_HIGH','H',95,100,'4.0');
INSERT INTO gradescale VALUES('GS_MED','M',70,94.99,'3.0');
INSERT INTO gradescale VALUES('GS_LOW','L',50,69.99,'2.0');
INSERT INTO gradescale VALUES('GS_BORDER','B0',49.5,50,'1.9');
INSERT INTO gradescale VALUES('GS_CUSTOM','X',0,100,'X');

INSERT INTO semester VALUES(1,'Fall 2023',DATE '2023-09-01',DATE '2023-12-15',2023);
INSERT INTO semester VALUES(2,'Spring 2024',DATE '2024-01-15',DATE '2024-05-15',2024);
INSERT INTO semester VALUES(3,'Summer 2024',DATE '2024-06-01',DATE '2024-08-01',2024);
INSERT INTO semester VALUES(4,'Fall 2024',DATE '2024-09-01',DATE '2024-12-15',2024);
INSERT INTO semester VALUES(5,'Spring 2025',DATE '2025-01-15',DATE '2025-05-15',2025);
INSERT INTO semester VALUES(6,'Summer 2025',DATE '2025-06-01',DATE '2025-08-01',2025);
INSERT INTO semester VALUES(7,'Fall 2025',DATE '2025-09-01',DATE '2025-12-15',2025);
INSERT INTO semester VALUES(8,'Spring 2026',DATE '2026-01-15',DATE '2026-05-15',2026);
INSERT INTO semester VALUES(9,'Summer 2026',DATE '2026-06-01',DATE '2026-08-01',2026);
INSERT INTO semester VALUES(10,'Fall 2026',DATE '2026-09-01',DATE '2026-12-15',2026);
INSERT INTO semester VALUES(11,'Winter 2023',DATE '2023-12-20',DATE '2024-01-10',2023);
INSERT INTO semester VALUES(12,'Short 2024',DATE '2024-07-01',DATE '2024-07-30',2024);
INSERT INTO semester VALUES(13,'TermA 2023',DATE '2023-02-01',DATE '2023-05-03',2023);
INSERT INTO semester VALUES(14,'TermB 2023',DATE '2023-06-01',DATE '2023-08-31',2023);
INSERT INTO semester VALUES(15,'Evening 2024',DATE '2024-09-01',DATE '2024-11-30',2024);
INSERT INTO semester VALUES(16,'Winter 2024',DATE '2024-12-20',DATE '2025-01-10',2024);
INSERT INTO semester VALUES(17,'Experimental',DATE '2025-03-01',DATE '2025-03-31',2025);
INSERT INTO semester VALUES(18,'Accelerated',DATE '2024-05-20',DATE '2024-06-20',2024);
INSERT INTO semester VALUES(19,'Bridge',DATE '2024-08-01',DATE '2024-08-31',2024);
INSERT INTO semester VALUES(20,'Open',DATE '2023-10-01',DATE '2023-12-01',2023);


INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'CSE101',1,'GS_A');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(2,'CSE101',1,'GS_B');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'CSE102',2,'GS_A');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'CSE103',2,'GS_A-');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'CSE104',3,'GS_B+');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'CSE105',3,'GS_A');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(2,'CSE102',2,'GS_B');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'EEE101',1,'GS_B');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'MTH101',1,'GS_A');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(2,'MTH101',2,'GS_B');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'BUS101',1,'GS_B');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'PHY101',1,'GS_C');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'ENG101',1,'GS_A');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'CHM101',2,'GS_B');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'BIO101',2,'GS_B+');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'ARC101',1,'GS_A');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(2,'CSE103',3,'GS_A');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'LAW101',1,'GS_C');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'EDU101',1,'GS_B');
INSERT INTO section (section_number,course_id,semester_id,grade_scale_id) VALUES(1,'DES101',1,'GS_A');


INSERT INTO instructor VALUES('INS001','Dr. A Rahman',1,'DPT01','arahman@univ.edu');
INSERT INTO instructor VALUES('INS002','Dr. Z Karim',1,'DPT01','zkarim@univ.edu');
INSERT INTO instructor VALUES('INS003','Ms. S Hossain',2,'DPT02','shossain@univ.edu');
INSERT INTO instructor VALUES('INS004','Mr. M Khan',3,'DPT03','mkhan@univ.edu');
INSERT INTO instructor VALUES('INS005','Dr. R Islam',1,'DPT04','rislam@univ.edu');
INSERT INTO instructor VALUES('INS006','Ms. N Akter',2,'DPT05','nakter@univ.edu');
INSERT INTO instructor VALUES('INS007','Dr. B Chowdhury',1,'DPT06','bchowdhury@univ.edu');
INSERT INTO instructor VALUES('INS008','Mr. T Ahmed',3,'DPT07','tahmed@univ.edu');
INSERT INTO instructor VALUES('INS009','Dr. P Roy',1,'DPT08','proy@univ.edu');
INSERT INTO instructor VALUES('INS010','Ms. L Sultana',2,'DPT09','lsultana@univ.edu');
INSERT INTO instructor VALUES('INS011','Dr. O Rahim',1,'DPT10','orahim@univ.edu');
INSERT INTO instructor VALUES('INS012','Mr. Q Siddique',3,'DPT11','qsidd@univ.edu');
INSERT INTO instructor VALUES('INS013','Ms. K Hasan',2,'DPT12','khasan@univ.edu');
INSERT INTO instructor VALUES('INS014','Dr. H Karim',1,'DPT13','hkarim@univ.edu');
INSERT INTO instructor VALUES('INS015','Mr. G Paul',3,'DPT14','gpaul@univ.edu');
INSERT INTO instructor VALUES('INS016','Ms. Y Sayeed',2,'DPT15','ysayeed@univ.edu');
INSERT INTO instructor VALUES('INS017','Dr. I Noman',1,'DPT16','inoman@univ.edu');
INSERT INTO instructor VALUES('INS018','Mr. U Bappy',2,'DPT17','ubappy@univ.edu');
INSERT INTO instructor VALUES('INS019','Ms. F Nahar',2,'DPT18','fnahar@univ.edu');
INSERT INTO instructor VALUES('INS020','Dr. K Rana',1,'DPT19','krana@univ.edu');



INSERT INTO assesment VALUES('ASM001','Quiz','Quiz Set 1',20,10,'SEC1001');
INSERT INTO assesment VALUES('ASM002','Mid','Midterm 1',50,30,'SEC1002');
INSERT INTO assesment VALUES('ASM003','Final','Final Exam Part A',100,50,'SEC1003');
INSERT INTO assesment VALUES('ASM004','Lab','Lab Assessment',30,10,'SEC1004');
INSERT INTO assesment VALUES('ASM005','Project','Course Project',100,20,'SEC1005');
INSERT INTO assesment VALUES('ASM006','Assignment','Assignment Set',20,5,'SEC1006');
INSERT INTO assesment VALUES('ASM007','Viva','Viva Voce',30,5,'SEC1007');
INSERT INTO assesment VALUES('ASM008','Attendance','Attendance Marks',5,5,'SEC1008');
INSERT INTO assesment VALUES('ASM009','TermPaper','Term Paper',50,10,'SEC1009');
INSERT INTO assesment VALUES('ASM010','Practical','Practical Exam',40,10,'SEC1010');
INSERT INTO assesment VALUES('ASM011','Quiz','Quiz Set 2',20,10,'SEC1011');
INSERT INTO assesment VALUES('ASM012','Mid','Midterm 2',50,30,'SEC1012');
INSERT INTO assesment VALUES('ASM013','Final','Final B',100,50,'SEC1013');
INSERT INTO assesment VALUES('ASM014','Lab','Lab B',30,10,'SEC1014');
INSERT INTO assesment VALUES('ASM015','Project','Project B',100,20,'SEC1015');
INSERT INTO assesment VALUES('ASM016','Assignment','Assignment B',20,5,'SEC1016');
INSERT INTO assesment VALUES('ASM017','Viva','Viva B',30,5,'SEC1017');
INSERT INTO assesment VALUES('ASM018','Attendance','Attendance B',5,5,'SEC1018');
INSERT INTO assesment VALUES('ASM019','CaseStudy','Case Study',40,10,'SEC1019');
INSERT INTO assesment VALUES('ASM020','Lab','Lab C',30,10,'SEC1020');




INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Quiz 1',10,10,'ASM001');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Quiz 2',10,10,'ASM001');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Midterm',30,30,'ASM002');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Midterm Part B',20,20,'ASM002');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Final A',50,50,'ASM003');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Final B',50,50,'ASM003');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Lab 1',15,10,'ASM004');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Lab 2',15,10,'ASM004');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Proposal',20,15,'ASM005');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Project Final',80,65,'ASM005');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Assign 1',10,5,'ASM006');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Assign 2',10,5,'ASM006');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Viva',20,10,'ASM007');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Presentation',30,20,'ASM007');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Attendance',5,5,'ASM008');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('ClassTest',15,10,'ASM008');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('CaseStudy',40,30,'ASM009');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('TermPaper',50,40,'ASM009');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('PeerReview',10,5,'ASM010');
INSERT INTO asses_item (label,assesmentitem_max_mark,item_weight,assesment_id) VALUES('Practical',30,20,'ASM010');


INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.3','CO1','ITM1001','CSE101','ASM001');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.7','CO2','ITM1001','CSE101','ASM001');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.5','CO1','ITM1002','CSE101','ASM001');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.5','CO2','ITM1002','CSE101','ASM001');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.4','CO3','ITM1003','CSE102','ASM002');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.6','CO4','ITM1003','CSE102','ASM002');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.2','CO2','ITM1004','CSE102','ASM002');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.8','CO3','ITM1004','CSE102','ASM002');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.6','CO1','ITM1005','CSE103','ASM003');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.4','CO2','ITM1005','CSE103','ASM003');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.3','CO2','ITM1006','CSE103','ASM003');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.7','CO3','ITM1006','CSE103','ASM003');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.5','CO4','ITM1007','CSE104','ASM004');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.5','CO1','ITM1007','CSE104','ASM004');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.2','CO2','ITM1008','CSE104','ASM004');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.8','CO3','ITM1008','CSE104','ASM004');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.4','CO1','ITM1009','CSE105','ASM005');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.6','CO2','ITM1009','CSE105','ASM005');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.7','CO3','ITM1010','CSE105','ASM005');
INSERT INTO asses_item_co (weight_to_co,co_code,item_id,course_id,assesment_id) VALUES('0.3','CO4','ITM1010','CSE105','ASM005');


INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-25','SEC1001','STU001');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-25','SEC1001','STU002');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-25','SEC1002','STU003');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-26','SEC1002','STU004');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-26','SEC1003','STU005');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-27','SEC1003','STU006');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-27','SEC1004','STU007');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-28','SEC1004','STU008');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-28','SEC1005','STU009');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-29','SEC1005','STU010');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-29','SEC1006','STU011');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-30','SEC1006','STU012');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-08-30','SEC1007','STU013');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-09-01','SEC1007','STU014');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-09-01','SEC1008','STU015');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-09-02','SEC1008','STU016');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-09-02','SEC1009','STU017');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-09-03','SEC1009','STU018');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-09-03','SEC1010','STU019');
INSERT INTO enrollment (enrollment_date,section_id,student_id) VALUES(DATE '2023-09-04','SEC1010','STU020');



INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (8,'INS001','ITM1001','STU001','ASM001');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (9,'INS002','ITM1001','STU002','ASM001');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (28,'INS003','ITM1002','STU003','ASM002');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (25,'INS003','ITM1002','STU004','ASM002');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (45,'INS004','ITM1003','STU005','ASM003');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (50,'INS004','ITM1003','STU006','ASM003');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (12,'INS005','ITM1004','STU007','ASM004');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (14,'INS005','ITM1004','STU008','ASM004');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (18,'INS006','ITM1005','STU009','ASM005');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (70,'INS006','ITM1005','STU010','ASM005');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (7,'INS007','ITM1006','STU011','ASM006');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (9,'INS007','ITM1006','STU012','ASM006');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (15,'INS008','ITM1007','STU013','ASM007');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (20,'INS008','ITM1007','STU014','ASM007');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (5,'INS009','ITM1008','STU015','ASM008');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (12,'INS009','ITM1008','STU016','ASM008');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (30,'INS010','ITM1009','STU017','ASM009');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (40,'INS010','ITM1009','STU018','ASM009');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (25,'INS011','ITM1010','STU019','ASM010');

INSERT INTO student_mark (raw_mark,entered_by,item_id,student_id,assesment_id)
VALUES (18,'INS011','ITM1010','STU020','ASM010');




INSERT INTO student VALUES('STU001','Arif Ahmed',2022,1,'arif@uni.edu');
INSERT INTO student VALUES('STU002','Nabila Khan',2023,1,'nabila@uni.edu');
INSERT INTO student VALUES('STU003','Riya Das',2021,2,'riya@uni.edu');
INSERT INTO student VALUES('STU004','Omar Rahman',2022,1,'omar@uni.edu');
INSERT INTO student VALUES('STU005','Sadia Akter',2023,1,'sadia@uni.edu');
INSERT INTO student VALUES('STU006','Tariq Hossain',2022,3,'tariq@uni.edu');
INSERT INTO student VALUES('STU007','Mina Sultana',2021,4,'mina@uni.edu');
INSERT INTO student VALUES('STU008','Faisal Karim',2022,5,'faisal@uni.edu');
INSERT INTO student VALUES('STU009','Ratul Chowdhury',2023,1,'ratul@uni.edu');
INSERT INTO student VALUES('STU010','Lina Rahman',2022,6,'lina@uni.edu');
INSERT INTO student VALUES('STU011','Hasan Mia',2023,1,'hasan@uni.edu');
INSERT INTO student VALUES('STU012','Jannatul Ferdous',2021,1,'jannatul@uni.edu');
INSERT INTO student VALUES('STU013','Kamal Ahmed',2020,2,'kamal@uni.edu');
INSERT INTO student VALUES('STU014','Tania Begum',2022,3,'tania@uni.edu');
INSERT INTO student VALUES('STU015','Zainul Abedin',2023,4,'zainul@uni.edu');
INSERT INTO student VALUES('STU016','Moushumi',2021,5,'moushumi@uni.edu');
INSERT INTO student VALUES('STU017','Arafat',2022,6,'arafat@uni.edu');
INSERT INTO student VALUES('STU018','Samiha',2023,1,'samiha@uni.edu');
INSERT INTO student VALUES('STU019','Imran',2022,1,'imran@uni.edu');
INSERT INTO student VALUES('STU020','Farzana',2021,2,'farzana@uni.edu');





-- ASM_1
INSERT INTO STUDENT_MARK (RAW_MARK, ENTERED_BY, ENTERED_AT, STUDENT_ID, ASSESMENT_ID, ITEM_ID) VALUES (2, 'INS002', TO_DATE('14092025','DDMMYYYY'), 'STU003','ASM_1','AI_4');
INSERT INTO STUDENT_MARK (RAW_MARK, ENTERED_BY, ENTERED_AT, STUDENT_ID, ASSESMENT_ID, ITEM_ID) VALUES (5, 'INS002', TO_DATE('14092025','DDMMYYYY'), 'STU003','ASM_1','AI_5');

-- ASM_2
INSERT INTO STUDENT_MARK (RAW_MARK, ENTERED_BY, ENTERED_AT, STUDENT_ID, ASSESMENT_ID, ITEM_ID) VALUES (4, 'INS002', TO_DATE('15092025','DDMMYYYY'), 'STU003','ASM_2','AI_13');
INSERT INTO STUDENT_MARK VALUES (5, 'INS002', TO_DATE('15092025','DDMMYYYY'), 'STU003','ASM_2','AI_33');

-- ASM_21
INSERT INTO STUDENT_MARK VALUES (5, 'INS002', TO_DATE('16092025','DDMMYYYY'), 'STU003','ASM_21','AI_30');
INSERT INTO STUDENT_MARK VALUES (4, 'INS002', TO_DATE('16092025','DDMMYYYY'), 'STU003','ASM_21','AI_12');

-- ASM_22
INSERT INTO STUDENT_MARK VALUES (11, 'INS002', TO_DATE('17092025','DDMMYYYY'), 'STU003','ASM_22','AI_9');
INSERT INTO STUDENT_MARK VALUES (10, 'INS002', TO_DATE('17092025','DDMMYYYY'), 'STU003','ASM_22','AI_27');

-- ASM_25
INSERT INTO STUDENT_MARK VALUES (3, 'INS002', TO_DATE('18092025','DDMMYYYY'), 'STU003','ASM_25','AI_10');
INSERT INTO STUDENT_MARK VALUES (7, 'INS002', TO_DATE('18092025','DDMMYYYY'), 'STU003','ASM_25','AI_28');

-- ASM_26
INSERT INTO STUDENT_MARK VALUES (4, 'INS002', TO_DATE('19092025','DDMMYYYY'), 'STU003','ASM_26','AI_31');
INSERT INTO STUDENT_MARK VALUES (5, 'INS002', TO_DATE('19092025','DDMMYYYY'), 'STU003','ASM_26','AI_32');

-- ASM_3
INSERT INTO STUDENT_MARK VALUES (40, 'INS002', TO_DATE('20092025','DDMMYYYY'), 'STU003','ASM_3','AI_7');
INSERT INTO STUDENT_MARK VALUES (45, 'INS002', TO_DATE('20092025','DDMMYYYY'), 'STU003','ASM_3','AI_6');

-- ASM_4
INSERT INTO STUDENT_MARK VALUES (4, 'INS002', TO_DATE('21092025','DDMMYYYY'), 'STU003','ASM_4','AI_25');
INSERT INTO STUDENT_MARK VALUES (5, 'INS002', TO_DATE('21092025','DDMMYYYY'), 'STU003','ASM_4','AI_8');

-- ASM_6
INSERT INTO STUDENT_MARK VALUES (10, 'INS002', TO_DATE('22092025','DDMMYYYY'), 'STU003','ASM_6','AI_29');
INSERT INTO STUDENT_MARK VALUES (9, 'INS002', TO_DATE('22092025','DDMMYYYY'), 'STU003','ASM_6','AI_11');


-- ASM_1
INSERT INTO STUDENT_MARK VALUES (3, 'INS003', TO_DATE('23092025','DDMMYYYY'), 'STU004','ASM_1','AI_4');
INSERT INTO STUDENT_MARK VALUES (4, 'INS003', TO_DATE('23092025','DDMMYYYY'), 'STU004','ASM_1','AI_5');

-- ASM_2
INSERT INTO STUDENT_MARK VALUES (5, 'INS003', TO_DATE('24092025','DDMMYYYY'), 'STU004','ASM_2','AI_13');
INSERT INTO STUDENT_MARK VALUES (4, 'INS003', TO_DATE('24092025','DDMMYYYY'), 'STU004','ASM_2','AI_33');

-- ASM_21
INSERT INTO STUDENT_MARK VALUES (4, 'INS003', TO_DATE('25092025','DDMMYYYY'), 'STU004','ASM_21','AI_30');
INSERT INTO STUDENT_MARK VALUES (5, 'INS003', TO_DATE('25092025','DDMMYYYY'), 'STU004','ASM_21','AI_12');

-- ASM_22
INSERT INTO STUDENT_MARK VALUES (12, 'INS003', TO_DATE('26092025','DDMMYYYY'), 'STU004','ASM_22','AI_9');
INSERT INTO STUDENT_MARK VALUES (11, 'INS003', TO_DATE('26092025','DDMMYYYY'), 'STU004','ASM_22','AI_27');

-- ASM_25
INSERT INTO STUDENT_MARK VALUES (5, 'INS003', TO_DATE('27092025','DDMMYYYY'), 'STU004','ASM_25','AI_10');
INSERT INTO STUDENT_MARK VALUES (6, 'INS003', TO_DATE('27092025','DDMMYYYY'), 'STU004','ASM_25','AI_28');

-- ASM_26
INSERT INTO STUDENT_MARK VALUES (3, 'INS003', TO_DATE('28092025','DDMMYYYY'), 'STU004','ASM_26','AI_31');
INSERT INTO STUDENT_MARK VALUES (4, 'INS003', TO_DATE('28092025','DDMMYYYY'), 'STU004','ASM_26','AI_32');

-- ASM_3
INSERT INTO STUDENT_MARK VALUES (45, 'INS003', TO_DATE('29092025','DDMMYYYY'), 'STU004','ASM_3','AI_7');
INSERT INTO STUDENT_MARK VALUES (42, 'INS003', TO_DATE('29092025','DDMMYYYY'), 'STU004','ASM_3','AI_6');

-- ASM_4
INSERT INTO STUDENT_MARK VALUES (4, 'INS003', TO_DATE('30102025','DDMMYYYY'), 'STU004','ASM_4','AI_25');
INSERT INTO STUDENT_MARK VALUES (5, 'INS003', TO_DATE('30102025','DDMMYYYY'), 'STU004','ASM_4','AI_8');

-- ASM_6
INSERT INTO STUDENT_MARK VALUES (9, 'INS003', TO_DATE('01102025','DDMMYYYY'), 'STU004','ASM_6','AI_29');
INSERT INTO STUDENT_MARK VALUES (10, 'INS003', TO_DATE('01102025','DDMMYYYY'), 'STU004','ASM_6','AI_11');

-- ASM_1
INSERT INTO STUDENT_MARK VALUES (4, 'INS004', TO_DATE('12092025','DDMMYYYY'), 'STU005','ASM_1','AI_4');
INSERT INTO STUDENT_MARK VALUES (3, 'INS004', TO_DATE('12092025','DDMMYYYY'), 'STU005','ASM_1','AI_5');

-- ASM_2
INSERT INTO STUDENT_MARK VALUES (5, 'INS004', TO_DATE('13092025','DDMMYYYY'), 'STU005','ASM_2','AI_13');
INSERT INTO STUDENT_MARK VALUES (5, 'INS004', TO_DATE('13092025','DDMMYYYY'), 'STU005','ASM_2','AI_33');

-- ASM_21
INSERT INTO STUDENT_MARK VALUES (4, 'INS004', TO_DATE('14092025','DDMMYYYY'), 'STU005','ASM_21','AI_30');
INSERT INTO STUDENT_MARK VALUES (4, 'INS004', TO_DATE('14092025','DDMMYYYY'), 'STU005','ASM_21','AI_12');

-- ASM_22
INSERT INTO STUDENT_MARK VALUES (11, 'INS004', TO_DATE('15092025','DDMMYYYY'), 'STU005','ASM_22','AI_9');
INSERT INTO STUDENT_MARK VALUES (10, 'INS004', TO_DATE('15092025','DDMMYYYY'), 'STU005','ASM_22','AI_27');

-- ASM_25
INSERT INTO STUDENT_MARK VALUES (2, 'INS004', TO_DATE('16092025','DDMMYYYY'), 'STU005','ASM_25','AI_10');
INSERT INTO STUDENT_MARK VALUES (8, 'INS004', TO_DATE('16092025','DDMMYYYY'), 'STU005','ASM_25','AI_28');

-- ASM_26
INSERT INTO STUDENT_MARK VALUES (5, 'INS004', TO_DATE('17092025','DDMMYYYY'), 'STU005','ASM_26','AI_31');
INSERT INTO STUDENT_MARK VALUES (4, 'INS004', TO_DATE('17092025','DDMMYYYY'), 'STU005','ASM_26','AI_32');

-- ASM_3
INSERT INTO STUDENT_MARK VALUES (40, 'INS004', TO_DATE('18092025','DDMMYYYY'), 'STU005','ASM_3','AI_7');
INSERT INTO STUDENT_MARK VALUES (45, 'INS004', TO_DATE('18092025','DDMMYYYY'), 'STU005','ASM_3','AI_6');

-- ASM_4
INSERT INTO STUDENT_MARK VALUES (5, 'INS004', TO_DATE('19092025','DDMMYYYY'), 'STU005','ASM_4','AI_25');
INSERT INTO STUDENT_MARK VALUES (4, 'INS004', TO_DATE('19092025','DDMMYYYY'), 'STU005','ASM_4','AI_8');

-- ASM_6
INSERT INTO STUDENT_MARK VALUES (10, 'INS004', TO_DATE('20092025','DDMMYYYY'), 'STU005','ASM_6','AI_29');
INSERT INTO STUDENT_MARK VALUES (9, 'INS004', TO_DATE('20092025','DDMMYYYY'), 'STU005','ASM_6','AI_11');

-- ASM_1
INSERT INTO STUDENT_MARK VALUES (5, 'INS005', TO_DATE('21092025','DDMMYYYY'), 'STU006','ASM_1','AI_4');
INSERT INTO STUDENT_MARK VALUES (4, 'INS005', TO_DATE('21092025','DDMMYYYY'), 'STU006','ASM_1','AI_5');

-- ASM_2
INSERT INTO STUDENT_MARK VALUES (3, 'INS005', TO_DATE('22092025','DDMMYYYY'), 'STU006','ASM_2','AI_13');
INSERT INTO STUDENT_MARK VALUES (5, 'INS005', TO_DATE('22092025','DDMMYYYY'), 'STU006','ASM_2','AI_33');

-- ASM_21
INSERT INTO STUDENT_MARK VALUES (5, 'INS005', TO_DATE('23092025','DDMMYYYY'), 'STU006','ASM_21','AI_30');
INSERT INTO STUDENT_MARK VALUES (4, 'INS005', TO_DATE('23092025','DDMMYYYY'), 'STU006','ASM_21','AI_12');

-- ASM_22
INSERT INTO STUDENT_MARK VALUES (12, 'INS005', TO_DATE('24092025','DDMMYYYY'), 'STU006','ASM_22','AI_9');
INSERT INTO STUDENT_MARK VALUES (11, 'INS005', TO_DATE('24092025','DDMMYYYY'), 'STU006','ASM_22','AI_27');

-- ASM_25
INSERT INTO STUDENT_MARK VALUES (5, 'INS005', TO_DATE('25092025','DDMMYYYY'), 'STU006','ASM_25','AI_10');
INSERT INTO STUDENT_MARK VALUES (4, 'INS005', TO_DATE('25092025','DDMMYYYY'), 'STU006','ASM_25','AI_28');

-- ASM_26
INSERT INTO STUDENT_MARK VALUES (3, 'INS005', TO_DATE('26092025','DDMMYYYY'), 'STU006','ASM_26','AI_31');
INSERT INTO STUDENT_MARK VALUES (5, 'INS005', TO_DATE('26092025','DDMMYYYY'), 'STU006','ASM_26','AI_32');

-- ASM_3
INSERT INTO STUDENT_MARK VALUES (42, 'INS005', TO_DATE('27092025','DDMMYYYY'), 'STU006','ASM_3','AI_7');
INSERT INTO STUDENT_MARK VALUES (43, 'INS005', TO_DATE('27092025','DDMMYYYY'), 'STU006','ASM_3','AI_6');

-- ASM_4
INSERT INTO STUDENT_MARK VALUES (5, 'INS005', TO_DATE('28092025','DDMMYYYY'), 'STU006','ASM_4','AI_25');
INSERT INTO STUDENT_MARK VALUES (4, 'INS005', TO_DATE('28092025','DDMMYYYY'), 'STU006','ASM_4','AI_8');

-- ASM_6
INSERT INTO STUDENT_MARK VALUES (10, 'INS005', TO_DATE('29092025','DDMMYYYY'), 'STU006','ASM_6','AI_29');
INSERT INTO STUDENT_MARK VALUES (9, 'INS005', TO_DATE('29092025','DDMMYYYY'), 'STU006','ASM_6','AI_11');

-- ASM_1
INSERT INTO STUDENT_MARK VALUES (4, 'INS006', TO_DATE('01092025','DDMMYYYY'), 'STU007','ASM_1','AI_4');
INSERT INTO STUDENT_MARK VALUES (5, 'INS006', TO_DATE('01092025','DDMMYYYY'), 'STU007','ASM_1','AI_5');

-- ASM_2
INSERT INTO STUDENT_MARK VALUES (4, 'INS006', TO_DATE('02092025','DDMMYYYY'), 'STU007','ASM_2','AI_13');
INSERT INTO STUDENT_MARK VALUES (5, 'INS006', TO_DATE('02092025','DDMMYYYY'), 'STU007','ASM_2','AI_33');

-- ASM_21
INSERT INTO STUDENT_MARK VALUES (3, 'INS006', TO_DATE('03092025','DDMMYYYY'), 'STU007','ASM_21','AI_30');
INSERT INTO STUDENT_MARK VALUES (5, 'INS006', TO_DATE('03092025','DDMMYYYY'), 'STU007','ASM_21','AI_12');

-- ASM_22
INSERT INTO STUDENT_MARK VALUES (11, 'INS006', TO_DATE('04092025','DDMMYYYY'), 'STU007','ASM_22','AI_9');
INSERT INTO STUDENT_MARK VALUES (12, 'INS006', TO_DATE('04092025','DDMMYYYY'), 'STU007','ASM_22','AI_27');

-- ASM_25
INSERT INTO STUDENT_MARK VALUES (5, 'INS006', TO_DATE('05092025','DDMMYYYY'), 'STU007','ASM_25','AI_10');
INSERT INTO STUDENT_MARK VALUES (6, 'INS006', TO_DATE('05092025','DDMMYYYY'), 'STU007','ASM_25','AI_28');

-- ASM_26
INSERT INTO STUDENT_MARK VALUES (4, 'INS006', TO_DATE('06092025','DDMMYYYY'), 'STU007','ASM_26','AI_31');
INSERT INTO STUDENT_MARK VALUES (5, 'INS006', TO_DATE('06092025','DDMMYYYY'), 'STU007','ASM_26','AI_32');

-- ASM_3
INSERT INTO STUDENT_MARK VALUES (46, 'INS006', TO_DATE('07092025','DDMMYYYY'), 'STU007','ASM_3','AI_7');
INSERT INTO STUDENT_MARK VALUES (44, 'INS006', TO_DATE('07092025','DDMMYYYY'), 'STU007','ASM_3','AI_6');

-- ASM_4
INSERT INTO STUDENT_MARK VALUES (5, 'INS006', TO_DATE('08092025','DDMMYYYY'), 'STU007','ASM_4','AI_25');
INSERT INTO STUDENT_MARK VALUES (3, 'INS006', TO_DATE('08092025','DDMMYYYY'), 'STU007','ASM_4','AI_8');

-- ASM_6
INSERT INTO STUDENT_MARK VALUES (10, 'INS006', TO_DATE('09092025','DDMMYYYY'), 'STU007','ASM_6','AI_29');
INSERT INTO STUDENT_MARK VALUES (9, 'INS006', TO_DATE('09092025','DDMMYYYY'), 'STU007','ASM_6','AI_11');

-- ASM_1
INSERT INTO STUDENT_MARK VALUES (5, 'INS007', TO_DATE('10092025','DDMMYYYY'), 'STU008','ASM_1','AI_4');
INSERT INTO STUDENT_MARK VALUES (4, 'INS007', TO_DATE('10092025','DDMMYYYY'), 'STU008','ASM_1','AI_5');

-- ASM_2
INSERT INTO STUDENT_MARK VALUES (3, 'INS007', TO_DATE('11092025','DDMMYYYY'), 'STU008','ASM_2','AI_13');
INSERT INTO STUDENT_MARK VALUES (5, 'INS007', TO_DATE('11092025','DDMMYYYY'), 'STU008','ASM_2','AI_33');

-- ASM_21
INSERT INTO STUDENT_MARK VALUES (4, 'INS007', TO_DATE('12092025','DDMMYYYY'), 'STU008','ASM_21','AI_30');
INSERT INTO STUDENT_MARK VALUES (5, 'INS007', TO_DATE('12092025','DDMMYYYY'), 'STU008','ASM_21','AI_12');

-- ASM_22
INSERT INTO STUDENT_MARK VALUES (10, 'INS007', TO_DATE('13092025','DDMMYYYY'), 'STU008','ASM_22','AI_9');
INSERT INTO STUDENT_MARK VALUES (11, 'INS007', TO_DATE('13092025','DDMMYYYY'), 'STU008','ASM_22','AI_27');

-- ASM_25
INSERT INTO STUDENT_MARK VALUES (5, 'INS007', TO_DATE('14092025','DDMMYYYY'), 'STU008','ASM_25','AI_10');
INSERT INTO STUDENT_MARK VALUES (4, 'INS007', TO_DATE('14092025','DDMMYYYY'), 'STU008','ASM_25','AI_28');

-- ASM_26
INSERT INTO STUDENT_MARK VALUES (3, 'INS007', TO_DATE('15092025','DDMMYYYY'), 'STU008','ASM_26','AI_31');
INSERT INTO STUDENT_MARK VALUES (5, 'INS007', TO_DATE('15092025','DDMMYYYY'), 'STU008','ASM_26','AI_32');

-- ASM_3
INSERT INTO STUDENT_MARK VALUES (41, 'INS007', TO_DATE('16092025','DDMMYYYY'), 'STU008','ASM_3','AI_7');
INSERT INTO STUDENT_MARK VALUES (43, 'INS007', TO_DATE('16092025','DDMMYYYY'), 'STU008','ASM_3','AI_6');

-- ASM_4
INSERT INTO STUDENT_MARK VALUES (4, 'INS007', TO_DATE('17092025','DDMMYYYY'), 'STU008','ASM_4','AI_25');
INSERT INTO STUDENT_MARK VALUES (5, 'INS007', TO_DATE('17092025','DDMMYYYY'), 'STU008','ASM_4','AI_8');

-- ASM_6
INSERT INTO STUDENT_MARK VALUES (9, 'INS007', TO_DATE('18092025','DDMMYYYY'), 'STU008','ASM_6','AI_29');
INSERT INTO STUDENT_MARK VALUES (10, 'INS007', TO_DATE('18092025','DDMMYYYY'), 'STU008','ASM_6','AI_11');

-- ASM_1
INSERT INTO STUDENT_MARK VALUES (4, 'INS008', TO_DATE('19092025','DDMMYYYY'), 'STU009','ASM_1','AI_4');
INSERT INTO STUDENT_MARK VALUES (5, 'INS008', TO_DATE('19092025','DDMMYYYY'), 'STU009','ASM_1','AI_5');

-- ASM_2
INSERT INTO STUDENT_MARK VALUES (5, 'INS008', TO_DATE('20092025','DDMMYYYY'), 'STU009','ASM_2','AI_13');
INSERT INTO STUDENT_MARK VALUES (4, 'INS008', TO_DATE('20092025','DDMMYYYY'), 'STU009','ASM_2','AI_33');

-- ASM_21
INSERT INTO STUDENT_MARK VALUES (3, 'INS008', TO_DATE('21092025','DDMMYYYY'), 'STU009','ASM_21','AI_30');
INSERT INTO STUDENT_MARK VALUES (5, 'INS008', TO_DATE('21092025','DDMMYYYY'), 'STU009','ASM_21','AI_12');

-- ASM_22
INSERT INTO STUDENT_MARK VALUES (12, 'INS008', TO_DATE('22092025','DDMMYYYY'), 'STU009','ASM_22','AI_9');
INSERT INTO STUDENT_MARK VALUES (11, 'INS008', TO_DATE('22092025','DDMMYYYY'), 'STU009','ASM_22','AI_27');

-- ASM_25
INSERT INTO STUDENT_MARK VALUES (5, 'INS008', TO_DATE('23092025','DDMMYYYY'), 'STU009','ASM_25','AI_10');
INSERT INTO STUDENT_MARK VALUES (4, 'INS008', TO_DATE('23092025','DDMMYYYY'), 'STU009','ASM_25','AI_28');

-- ASM_26
INSERT INTO STUDENT_MARK VALUES (3, 'INS008', TO_DATE('24092025','DDMMYYYY'), 'STU009','ASM_26','AI_31');
INSERT INTO STUDENT_MARK VALUES (5, 'INS008', TO_DATE('24092025','DDMMYYYY'), 'STU009','ASM_26','AI_32');

-- ASM_3
INSERT INTO STUDENT_MARK VALUES (45, 'INS008', TO_DATE('25092025','DDMMYYYY'), 'STU009','ASM_3','AI_7');
INSERT INTO STUDENT_MARK VALUES (42, 'INS008', TO_DATE('25092025','DDMMYYYY'), 'STU009','ASM_3','AI_6');

-- ASM_4
INSERT INTO STUDENT_MARK VALUES (5, 'INS008', TO_DATE('26092025','DDMMYYYY'), 'STU009','ASM_4','AI_25');
INSERT INTO STUDENT_MARK VALUES (4, 'INS008', TO_DATE('26092025','DDMMYYYY'), 'STU009','ASM_4','AI_8');

-- ASM_6
INSERT INTO STUDENT_MARK VALUES (10, 'INS008', TO_DATE('27092025','DDMMYYYY'), 'STU009','ASM_6','AI_29');
INSERT INTO STUDENT_MARK VALUES (9, 'INS008', TO_DATE('27092025','DDMMYYYY'), 'STU009','ASM_6','AI_11');

-- ASM_1
INSERT INTO STUDENT_MARK VALUES (5, 'INS009', TO_DATE('28092025','DDMMYYYY'), 'STU010','ASM_1','AI_4');
INSERT INTO STUDENT_MARK VALUES (4, 'INS009', TO_DATE('28092025','DDMMYYYY'), 'STU010','ASM_1','AI_5');

-- ASM_2
INSERT INTO STUDENT_MARK VALUES (4, 'INS009', TO_DATE('29092025','DDMMYYYY'), 'STU010','ASM_2','AI_13');
INSERT INTO STUDENT_MARK VALUES (5, 'INS009', TO_DATE('29092025','DDMMYYYY'), 'STU010','ASM_2','AI_33');

-- ASM_21
INSERT INTO STUDENT_MARK VALUES (3, 'INS009', TO_DATE('30092025','DDMMYYYY'), 'STU010','ASM_21','AI_30');
INSERT INTO STUDENT_MARK VALUES (5, 'INS009', TO_DATE('30092025','DDMMYYYY'), 'STU010','ASM_21','AI_12');

-- ASM_22
INSERT INTO STUDENT_MARK VALUES (11, 'INS009', TO_DATE('01102025','DDMMYYYY'), 'STU010','ASM_22','AI_9');
INSERT INTO STUDENT_MARK VALUES (12, 'INS009', TO_DATE('01102025','DDMMYYYY'), 'STU010','ASM_22','AI_27');

-- ASM_25
INSERT INTO STUDENT_MARK VALUES (4, 'INS009', TO_DATE('02102025','DDMMYYYY'), 'STU010','ASM_25','AI_10');
INSERT INTO STUDENT_MARK VALUES (6, 'INS009', TO_DATE('02102025','DDMMYYYY'), 'STU010','ASM_25','AI_28');

-- ASM_26
INSERT INTO STUDENT_MARK VALUES (4, 'INS009', TO_DATE('03102025','DDMMYYYY'), 'STU010','ASM_26','AI_31');
INSERT INTO STUDENT_MARK VALUES (5, 'INS009', TO_DATE('03102025','DDMMYYYY'), 'STU010','ASM_26','AI_32');

-- ASM_3
INSERT INTO STUDENT_MARK VALUES (44, 'INS009', TO_DATE('04102025','DDMMYYYY'), 'STU010','ASM_3','AI_7');
INSERT INTO STUDENT_MARK VALUES (45, 'INS009', TO_DATE('04102025','DDMMYYYY'), 'STU010','ASM_3','AI_6');

-- ASM_4
INSERT INTO STUDENT_MARK VALUES (5, 'INS009', TO_DATE('05102025','DDMMYYYY'), 'STU010','ASM_4','AI_25');
INSERT INTO STUDENT_MARK VALUES (4, 'INS009', TO_DATE('05102025','DDMMYYYY'), 'STU010','ASM_4','AI_8');

-- ASM_6
INSERT INTO STUDENT_MARK VALUES (9, 'INS009', TO_DATE('06102025','DDMMYYYY'), 'STU010','ASM_6','AI_29');
INSERT INTO STUDENT_MARK VALUES (10, 'INS009', TO_DATE('06102025','DDMMYYYY'), 'STU010','ASM_6','AI_11');


INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-09-18','YYYY-MM-DD'), 'SEC1069', 'STU021');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-09-18','YYYY-MM-DD'), 'SEC1069', 'STU023');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-09-18','YYYY-MM-DD'), 'SEC1069', 'STU022');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-09-18','YYYY-MM-DD'), 'SEC1069', 'STU001');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-09-18','YYYY-MM-DD'), 'SEC1069', 'STU004');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-09-18','YYYY-MM-DD'), 'SEC1069', 'STU005');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-09-18','YYYY-MM-DD'), 'SEC1069', 'STU009');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-09-18','YYYY-MM-DD'), 'SEC1069', 'STU011');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-09-18','YYYY-MM-DD'), 'SEC1069', 'STU018');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-09-18','YYYY-MM-DD'), 'SEC1069', 'STU019');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-09-18','YYYY-MM-DD'), 'SEC1069', 'STU030');



INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-06-15','YYYY-MM-DD'), 'SEC1057', 'STU021');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-06-15','YYYY-MM-DD'), 'SEC1057', 'STU023');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-06-15','YYYY-MM-DD'), 'SEC1057', 'STU022');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-06-15','YYYY-MM-DD'), 'SEC1057', 'STU001');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-06-15','YYYY-MM-DD'), 'SEC1057', 'STU004');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-06-15','YYYY-MM-DD'), 'SEC1057', 'STU005');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-06-15','YYYY-MM-DD'), 'SEC1057', 'STU009');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-06-15','YYYY-MM-DD'), 'SEC1057', 'STU011');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-06-15','YYYY-MM-DD'), 'SEC1057', 'STU018');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-06-15','YYYY-MM-DD'), 'SEC1057', 'STU019');

INSERT INTO enrollment (enrollment_date, section_id, student_id)
VALUES (TO_DATE('2023-06-15','YYYY-MM-DD'), 'SEC1057', 'STU030');
