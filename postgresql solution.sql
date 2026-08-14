select * from healthcare_data


--1.What is the total number of patients and hospital admissions?

SELECT COUNT(*) AS total_admissions
FROM healthcare_data

--2.Which departments receive the highest number of patients?

SELECT
    "Hospital",
    COUNT(*) AS patient_records
FROM healthcare_data
GROUP BY "Hospital"
ORDER BY patient_records DESC
LIMIT 10;

--3. Which departments have the highest and lowest patient workload?

--HIGHEST

SELECT
    "Hospital",
    COUNT(*) AS patient_records
FROM healthcare_data
GROUP BY "Hospital"
ORDER BY patient_records DESC
LIMIT 1;

--LOWEST

SELECT
    "Hospital",
    COUNT(*) AS patient_records
FROM healthcare_data
GROUP BY "Hospital"
ORDER BY patient_records ASC
LIMIT 1;

--4. How does patient admission vary across different age groups and genders?

SELECT
    "Gender",
    COUNT(*) AS patient_records,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM healthcare_data),
        2
    ) AS percentage
FROM healthcare_data
GROUP BY "Gender"
ORDER BY patient_records DESC;


--5. What are the most common diagnoses or medical conditions?

select "Medical Condition" ,count(*) as patients_records
from healthcare_data
group by "Medical Condition"
order by patients_records desc
limit 3;

--6. What is the average length of stay for patients?

SELECT
    ROUND(
        AVG(
            "Discharge Date"::date - "Date of Admission"::date
        ),
        2
    ) AS average_length_of_stay
FROM healthcare_data;

--7. Which departments have the longest average length of stay?

SELECT
    "Hospital",
    ROUND(
        AVG(
            "Discharge Date"::date - "Date of Admission"::date
        ),
        2
    ) AS avg_length_of_stay,
    COUNT(*) AS patient_records
FROM healthcare_data
GROUP BY "Hospital"
HAVING COUNT(*) >= 5
ORDER BY avg_length_of_stay DESC;

--8. What is the average patient waiting time, and which departments have the longest waiting times?

SELECT
    "Hospital",
    ROUND(
        AVG(
            "Discharge Date"::date - "Date of Admission"::date
        ),
        2
    ) AS avg_length_of_stay,
    COUNT(*) AS patient_records
FROM healthcare_data
GROUP BY "Hospital"
HAVING COUNT(*) >= 5
ORDER BY avg_length_of_stay DESC;

--9. What is the hospital bed occupancy level, and which departments have the highest utilization?

SELECT
    "Hospital",
    COUNT(*) AS patient_records
FROM healthcare_data
GROUP BY "Hospital"
ORDER BY patient_records DESC;

--10. How does patient satisfaction vary across departments and services?

SELECT
    "Test Results",
    COUNT(*) AS patient_records,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM healthcare_data),
        2
    ) AS percentage
FROM healthcare_data
GROUP BY "Test Results"
ORDER BY patient_records DESC;

--11. What is the average treatment or medical cost per patient?

SELECT
    ROUND(AVG("Billing Amount")::numeric, 2) AS average_billing_amount
FROM healthcare_data;

--12. Which departments generate the highest healthcare costs or revenue?

SELECT
    "Hospital",
    COUNT(*) AS patient_records,
    ROUND(SUM("Billing Amount")::numeric, 2) AS total_billing,
    ROUND(AVG("Billing Amount")::numeric, 2) AS average_billing
FROM healthcare_data
GROUP BY "Hospital"
ORDER BY total_billing DESC;

--13. How do emergency and regular admissions differ in volume and performance?

SELECT
    "Admission Type",
    COUNT(*) AS admissions,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM healthcare_data),
        2
    ) AS percentage
FROM healthcare_data
GROUP BY "Admission Type"
ORDER BY admissions DESC;

--14. What factors appear to be associated with patient readmissions?

SELECT
    "Admission Type",
    "Medical Condition",
    COUNT(*) AS patient_records
FROM healthcare_data
GROUP BY
    "Admission Type",
    "Medical Condition"
ORDER BY
    "Admission Type",
    patient_records DESC;

--15. Are there noticeable trends in patient admissions over time?

SELECT
    DATE_TRUNC(
        'month',
        "Date of Admission"::date
    ) AS admission_month,
    "Admission Type",
    COUNT(*) AS admissions
FROM healthcare_data
GROUP BY
    admission_month,
    "Admission Type"
ORDER BY
    admission_month,
    "Admission Type";

--16. Which departments may require additional staff, beds, or other resources based on patient demand?

SELECT
    "Hospital",
    COUNT(*) AS patient_records,
    ROUND(SUM("Billing Amount")::numeric, 2) AS total_billing,
    ROUND(
        AVG(
            "Discharge Date"::date -
            "Date of Admission"::date
        )::numeric,
        2
    ) AS avg_length_of_stay
FROM healthcare_data
GROUP BY "Hospital"
HAVING COUNT(*) >= 5
ORDER BY patient_records DESC;

--17. What areas of hospital operations should management prioritize for improvement?

SELECT
    "Medical Condition",
    COUNT(*) AS patient_records,
    ROUND(AVG("Billing Amount")::numeric, 2) AS avg_billing,
    ROUND(
        AVG(
            "Discharge Date"::date -
            "Date of Admission"::date
        )::numeric,
        2
    ) AS avg_length_of_stay
FROM healthcare_data
GROUP BY "Medical Condition"
ORDER BY patient_records DESC;
