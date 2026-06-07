----------------------------------------------------------------------
--Question 1: Which patient has attended the highest number of appointments? 
--I would like to see the patient names from the patient table and the 
--total number of appointments from the appointment table to identify our 
---most active patients and better understand patient engagement.
---------------------------------------------------------------------
SELECT
    p.patient_id,
    p.first_name,
    p.last_name,
    COUNT(a.appointment_id) AS total_apointments
FROM patients p
INNER JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY
    p.patient_id,
    p.first_name,
    p.last_name
ORDER BY total_apointments DESC;

----------------------------------------------------------------------------
---Question 2: Which department handle the highest number of patient appointments?  
---I would like to see department names and appointment counts from the appointment 
--table to help allocate staff and resources more effectively.
------------------------------------------------------------------------------
SELECT
    department,
    COUNT(*) AS appointment_count
FROM appointments
GROUP BY department
ORDER BY appointment_count DESC;

---------------------------------------------------------------------------------
---Question 3:  What percentage of appointment are cancelled compared to completed 
---appointments? 
---I would like to see appointment status and count from the appointment table to 
---evaluate operational efficiency and patient commitment.
---------------------------------------------------------------------------------
SELECT
    appointments,
    COUNT(*) AS status_count,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM appointments),
        2
    ) AS percentage_of_total
FROM apointments
GROUP BY appointment_satus;

-------------------------------------------------------------------------------
---Question 4: Which doctors generate the highest appointment revenue? 
---I would like to see doctor names and total appointment costs from the 
---appointment table to evaluate service demand and financial performance.
------------------------------------------------------------------------------
SELECT
    doctor_name,
    SUM(appointment_cost) AS total_revenue
FROM appointments
GROUP BY doctor_name
ORDER BY total_revenue DESC;