create database hospital;
use hospital;

# Q.1 Appointments per doctor with rank (most to least busy)
table appointment;
table doctor;
table patient;

select d.DoctorID, d.Fname, D.Lname, 
	COUNT(a.AppointmentID) as TotalAppointment
from doctor d
	left join appointment a 
	on d.DoctorID = a.DoctorID
group by d.DoctorID, d.Fname, D.Lname
order by TotalAppointment DESC;
--------------------------------------------------------------------------------------------
# Q.2 Peak booking hours (by start time hour)
SELECT SUBSTR(a.Date, 12, 2) AS BookingHour, COUNT(*) AS TotalAppointments
FROM appointment a
GROUP BY BookingHour
ORDER BY TotalAppointments DESC;
-----------------------------------------------------------------------------------------------
# Q.3 Which doctor has the most appointments?
table appointment;
table doctor;

select d.DoctorID, d.Fname, D.Lname,
	COUNT(a.AppointmentID) as TotalAppointment
from doctor d
	left join appointment a 
    on d.DoctorID = a.DoctorID
group by d.DoctorID, d.Fname, D.Lname
order by TotalAppointment DESC
limit 1;
--------------------------------------------------------------------------------------------------
# Q.4 How many patients does each doctor treat?
table appointment;
table doctor;

select d.DoctorID, d.Fname, d.Lname, 
	COUNT(distinct PatientID) Patients
from doctor d
	left join appointment a 
    on d.DoctorID = a.DoctorID
group by d.DoctorID, d.Fname, d.Lname
order by Patients DESC;
--------------------------------------------------------------------------------------------------
# Q.5 Doctor–patient pairs with most interactions (top 10)
table appointment;

select DoctorID, PatientID, 
	COUNT(AppointmentID) as Interactions
from appointment
group by DoctorID, PatientID
order by interactions DESC
limit 10;
---------------------------------------------------------------------------------------------------
# Q.6 First and most recent visit per patient (with total visits)
table appointment;

select PatientID, 
	MIN(Date) as FirstVisit, 
    MAX(Date) as MostRecentVisit, 
    COUNT(AppointmentID) as MostVisit
from appointment
group by PatientID;
