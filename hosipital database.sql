-- ADAMA SCIENCE AND TECHNOLOGY UNIVERSITY
-- School of Electrical and Computing
-- Department of CSE
-- Course Name: Database Systems
-- Project Title: Hospital Management System
-- Name: yohannes desta
-- ID_No: UGR/35682/16
-- Section: 3, G6

-- table creation
CREATE TABLE patient (
  patient_id INT PRIMARY KEY,
  name VARCHAR(20),  -- Increased length for name
  birth DATE,
  medical_history VARCHAR(255)
);

CREATE TABLE service (
  service_id INT PRIMARY KEY,
  name VARCHAR(20),
  service_charge DECIMAL(10,2)
);


CREATE TABLE doctor (
  doctor_id INT PRIMARY KEY,
  name  VARCHAR(20) unique,
  specialty VARCHAR(100)  -- Ensure this column exists
);

CREATE TABLE appointments (
  appointment_id INT PRIMARY KEY,
  patient_id INT,
  doctor_id INT,
  appointment_date DATE,
  time TIME,
  FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
  FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
);

CREATE TABLE bill (
  bill_id INT PRIMARY KEY,
  patient_id INT,
  bill_date DATE,
  service_id INT,
  medication_cost DECIMAL,
  bill_status BOOLEAN,  -- 1 = unpaid, 0 = paid
  FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
  FOREIGN KEY (service_id) REFERENCES service(service_id)
);
-- table population

INSERT INTO patient (patient_id, name, birth, medical_history)
VALUES 
(1, 'John Doe', '1985-05-10', 'Diabetes'),
(2, 'Jane Smith', '1990-08-25', 'Hypertension'),
(3, 'Mark Johnson', '1978-02-15', 'Asthma'),
(4, 'Emily Davis', '2000-03-30', 'No major medical history'),
(5, 'Michael Brown', '1965-11-05', 'Heart Disease');

INSERT INTO doctor (doctor_id, name, specialty)
VALUES 
(1, 'Dr. Alice Johnson', 'Cardiologist'),
(2, 'Dr. Bob Smith', 'Dermatologist'),
(3, 'Dr. Charlie Davis', 'Neurologist'),
(4, 'Dr. Eva Green', 'Pediatrician'),
(5, 'Dr. Frank Miller', 'Orthopedic Surgeon');

INSERT INTO appointments (appointment_id, patient_id, doctor_id, appointment_date, time)
VALUES 
(1, 1, 1, '2025-05-12', '09:00:00'),
(2, 2, 2, '2025-05-13', '10:30:00'),
(3, 3, 3, '2025-05-14', '14:00:00'),
(4, 4, 4, '2025-05-15', '08:00:00'),
(5, 5, 5, '2025-05-16', '11:30:00');
INSERT INTO service (service_id, name, service_charge) VALUES
(1, 'General Checkup', 200.00),
(2, 'X-Ray', 350.00),
(3, 'Blood Test', 150.00),
(4, 'MRI Scan', 1200.00),
(5, 'Surgery', 5000.00);

INSERT INTO bill (bill_id, patient_id, bill_date, service_id, medication_cost, bill_status)
VALUES 
(1, 1, '2025-05-12', 1, 20.00, 1),
(2, 2, '2025-05-13', 2, 15.00, 1),
(3, 3, '2025-05-14', 3, 25.00, 0),
(4, 4, '2025-05-13', 4, 30.00, 0),
(5, 5, '2025-05-16', 5, 40.00, 0);
select * from service;
select * from bill;

-- Schedule appointments

-- checking an appoientment 
select * from appointments
where doctor_id=2
and appointment_date='2025-05-13'
and time = '11:30:00';
-- Schedule appointments
insert into appointments(appointment_id,patient_id,doctor_id,appointment_date,time)
VALUES(6,2,2,'2025-05-13','11:30:00');

-- bill generation

INSERT INTO bill (bill_id, patient_id, bill_date, service_id, medication_cost, bill_status)
VALUES (6, 1, '2025-05-12', 1, 20.00, 1);

-- selecting based on bill_date

SELECT 
	bill.patient_id,
	bill.bill_date,
	patient.name 
from bill 
JOIN patient ON bill.patient_id=patient.patient_id
where bill_date='2025-05-13';

-- update medical_history

update patient set medical_history = 'dead :('
where patient.patient_id=1 or patient.patient_id=2 or patient.patient_id=3 ;
select * from patient ;



-- update bill_status

select 
	bill.bill_status,
    bill.patient_id,
    patient.name
from bill
join patient on bill.patient_id = patient.patient_id
where bill_status=1
;
update bill 
set bill_status=1
where bill.patient_id=3;
select * from bill;

-- advanced selection

SELECT 
    appointments.appointment_id,
    appointments.doctor_id,
    appointments.patient_id,
    patient.name,
    doctor.name
FROM appointments
JOIN patient ON appointments.patient_id = patient.patient_id
JOIN doctor ON appointments.doctor_id = doctor.doctor_id;
