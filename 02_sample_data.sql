USE hospital_management_db;

INSERT INTO Department VALUES
(1,'Cardiology','Block A','0172-4001001','Heart and cardiovascular care'),
(2,'Neurology','Block B','0172-4001002','Brain and nervous system care'),
(3,'Pediatrics','Block C','0172-4001003','Child healthcare');

INSERT INTO Patient VALUES
(101,'Aarav','Sharma','2001-04-12','Male','B+','9876500001','aarav@example.com','12','Sector 15','Chandigarh','Punjab','160015'),
(102,'Meera','Kapoor','1998-09-21','Female','O+','9876500002','meera@example.com','44','Sector 20','Chandigarh','Punjab','160020'),
(103,'Kabir','Singh','2010-02-03','Male','A+','9876500003','kabir@example.com','8','Phase 3','Mohali','Punjab','160059'),
(104,'Anaya','Verma','1985-11-18','Female','AB+','9876500004','anaya@example.com','21','Sector 70','Mohali','Punjab','160071');

INSERT INTO Doctor VALUES
(201,1,'Dr. Rohan Mehta','MBBS, MD','Cardiologist','9876511001','rohan@hospital.test',12,800.00),
(202,2,'Dr. Neha Arora','MBBS, DM','Neurologist','9876511002','neha@hospital.test',9,900.00),
(203,3,'Dr. Aman Gill','MBBS, MD','Pediatrician','9876511003','aman@hospital.test',7,600.00);

INSERT INTO Appointment VALUES
(301,101,201,'2026-12-18','10:00:00','Scheduled','Routine heart check-up','2026-12-14'),
(302,102,202,'2026-12-16','11:30:00','Scheduled','Frequent headaches','2026-12-14'),
(303,103,203,'2026-12-12','09:30:00','Completed','Fever consultation','2026-12-10'),
(304,104,201,'2026-12-13','12:00:00','Cancelled','Follow-up visit','2026-12-11');

INSERT INTO Admission VALUES
(401,101,'2026-12-14',NULL,'Emergency','Observation for chest discomfort','Active'),
(402,103,'2026-12-01','2026-12-04','General','Viral fever','Discharged');

INSERT INTO Room VALUES
(501,'A-101','Private',1,2500.00,'Occupied'),
(502,'B-205','Semi-Private',2,1600.00,'Available'),
(503,'C-110','General',1,900.00,'Maintenance');

INSERT INTO Room_Allocation VALUES
(601,401,501,'2026-12-14',NULL),
(602,402,502,'2026-12-01','2026-12-04');

INSERT INTO Prescription VALUES
(701,201,101,'2026-12-14','Take medicines after meals','5 days','Routine cardiac observation'),
(702,203,103,'2026-12-02','Take adequate rest and fluids','3 days','Viral fever');

INSERT INTO Medicine VALUES
(801,'Paracetamol 500mg','ABC Pharma','Tablet',2.50,500,'2027-12-31'),
(802,'Vitamin C','Health Labs','Tablet',5.00,300,'2027-08-31'),
(803,'ORS Sachet','Wellness Ltd','Powder',18.00,200,'2027-06-30');

INSERT INTO Prescription_Medicine VALUES
(701,802,'1 tablet','Once daily','5 days',5,'After breakfast'),
(702,801,'1 tablet','Twice daily','3 days',6,'After meals'),
(702,803,'1 sachet','As needed','3 days',3,'Dissolve in clean water');

INSERT INTO Laboratory_Test VALUES
(901,'Complete Blood Count','Blood',450.00,'As per lab reference','Measures blood components'),
(902,'Blood Glucose','Biochemistry',200.00,'70-140 mg/dL','Measures blood sugar');

INSERT INTO Test_Record VALUES
(1001,101,901,'2026-12-14','Within reference range','Completed','Sample processed'),
(1002,103,902,'2026-12-03',NULL,'Pending','Report awaited');

INSERT INTO Invoice VALUES
(1101,101,'2026-12-14',1800.00,100.00,85.00,1785.00,'Partially Paid'),
(1102,103,'2026-12-04',1200.00,0.00,60.00,1260.00,'Paid');

INSERT INTO Payment VALUES
(1201,1101,'2026-12-14',500.00,'UPI','TXN-HMS-001','Successful'),
(1202,1102,'2026-12-04',1260.00,'Card','TXN-HMS-002','Successful');
