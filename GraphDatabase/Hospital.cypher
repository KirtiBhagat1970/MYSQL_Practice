
 // ==========================================
 // HOSPITAL MANAGEMENT SYSTEM
 // ==========================================

 // 1. Create database
 CREATE DATABASE hospital;

 // Select database
 :use hospital;


 // ==========================================
 // 2. CREATE NODES
 // ==========================================

 CREATE (a:Patient {name: "Amit", age: 25});

 CREATE (n:Patient {name: "Neha", age: 30});

 CREATE (d1:Doctor {name: "Dr. Raj"});

 CREATE (d2:Doctor {name: "Dr. Priya"});

 CREATE (c:Department {name: "Cardiology"});

 CREATE (neu:Department {name: "Neurology"});

 CREATE (h:Hospital {name: "City Hospital"});


 // ==========================================
 // 3. CREATE RELATIONSHIPS
 // ==========================================

 MATCH (p:Patient {name: "Amit"}),
       (d:Doctor {name: "Dr. Raj"})
 CREATE (p)-[:TREATED_BY]->(d);

 MATCH (p:Patient {name: "Neha"}),
       (d:Doctor {name: "Dr. Priya"})
 CREATE (p)-[:TREATED_BY]->(d);

 MATCH (d:Doctor {name: "Dr. Raj"}),
       (c:Department {name: "Cardiology"})
 CREATE (d)-[:WORKS_IN]->(c);

 MATCH (d:Doctor {name: "Dr. Priya"}),
       (n:Department {name: "Neurology"})
 CREATE (d)-[:WORKS_IN]->(n);

 MATCH (h:Hospital {name: "City Hospital"}),
       (c:Department)
 CREATE (h)-[:HAS_DEPARTMENT]->(c);


 // ==========================================
 // 4. QUERIES
 // ==========================================

 // Q1. Find all patients and doctors treating them

 MATCH (p:Patient)-[:TREATED_BY]->(d:Doctor)
 RETURN p.name AS Patient, d.name AS Doctor;


 // Q2. Find patients treated by Dr. Raj

 MATCH (p:Patient)-[:TREATED_BY]->(d:Doctor {name: "Dr. Raj"})
 RETURN p.name;


 // Q3. Find all doctors working in Cardiology

 MATCH (d:Doctor)-[:WORKS_IN]->(c:Department {name: "Cardiology"})
 RETURN d.name;


 // Q4. Find department where Dr. Priya works

 MATCH (d:Doctor {name: "Dr. Priya"})-[:WORKS_IN]->(c:Department)
 RETURN c.name;


 // Q5. Find doctor treating Amit

 MATCH (p:Patient {name: "Amit"})-[:TREATED_BY]->(d:Doctor)
 RETURN d.name;


 // Q6. Find patients treated by doctors working in Neurology

 MATCH (p:Patient)-[:TREATED_BY]->(d:Doctor)-[:WORKS_IN]->(c:Department {name: "Neurology"})
 RETURN p.name;


 // Q7. Find all departments in City Hospital

 MATCH (h:Hospital {name: "City Hospital"})-[:HAS_DEPARTMENT]->(c:Department)
 RETURN c.name;


 // Q8. Find all doctors working in City Hospital

 MATCH (h:Hospital {name: "City Hospital"})-[:HAS_DEPARTMENT]->(c:Department)<-[:WORKS_IN]-(d:Doctor)
 RETURN d.name;


 // Q9. Show complete hospital details with relationships

 MATCH (h:Hospital)-[r1:HAS_DEPARTMENT]->(c:Department)
 OPTIONAL MATCH (d:Doctor)-[r2:WORKS_IN]->(c)
 OPTIONAL MATCH (p:Patient)-[r3:TREATED_BY]->(d)
 RETURN h, r1, c, r2, d, r3, p;


 // Q10. List all patients

 MATCH (p:Patient)
 RETURN p;


 // Q11. Count total number of doctors

 MATCH (d:Doctor)
 RETURN COUNT(d) AS TotalDoctors;


 // Q12. Update Amit's age to 26

 MATCH (p:Patient {name: "Amit"})
 SET p.age = 26
 RETURN p;


 // Q13. Delete Neha's record and her relationships

 MATCH (p:Patient {name: "Neha"})
 DETACH DELETE p;


 // Q14. Drop hospital database

 :use system;
 DROP DATABASE hospital;


// 15. Find doctors whose names start with Dr.
MATCH (d:Doctor)
WHERE d.name STARTS WITH "Dr."
RETURN d;

// 16. Find patients whose age is between 20 and 28
MATCH (p:Patient)
WHERE p.age >= 20 AND p.age <= 28
RETURN p;

// 17. Find patients whose age is not equal to 25
MATCH (p:Patient)
WHERE p.age <> 25
RETURN p;

// 18. Find patients whose city property is missing or NULL
MATCH (p:Patient)
WHERE p.city IS NULL
RETURN p;

// 19. Add city Mumbai to Amit
MATCH (p:Patient {name:"Amit"})
SET p.city = "Mumbai"
RETURN p;

// 20. Remove city property from Amit
MATCH (p:Patient {name:"Amit"})
REMOVE p.city
RETURN p;

// 21. Create Rohan with multiple properties
CREATE (:Patient {name:"Rohan", age:24, city:"Pune", email:"rohan@gmail.com"});

// 22. Create multiple patient nodes in one statement
CREATE (:Patient {name:"Rahul", age:22}),
       (:Patient {name:"Priya", age:27}),
       (:Patient {name:"Karan", age:23});

// 23. Find nodes having both Patient and Person labels
MATCH (p:Patient:Person)
RETURN p;

// 24. Create REGISTERED_AT relationship between Amit and City Hospital
MATCH (p:Patient {name:"Amit"}), (h:Hospital {name:"City Hospital"})
CREATE (p)-[:REGISTERED_AT]->(h);

// 25. Add since and duration to Amit's treatment relationship
MATCH (p:Patient {name:"Amit"})-[r:TREATED_BY]->(d:Doctor)
SET r.since = 2024, r.duration = "6 months"
RETURN r;

// 26. Find all relationships connected to Amit
MATCH (p:Patient {name:"Amit"})-[r]-()
RETURN r;

// 27. Find all doctors and departments using undirected relationship
MATCH (d:Doctor)-[:WORKS_IN]-(dep:Department)
RETURN d, dep;

// 28. Delete only REGISTERED_AT relationship
MATCH (p:Patient {name:"Amit"})-[r:REGISTERED_AT]-(h:Hospital)
DELETE r;

// 29. Find patients who have no treatment relationship
MATCH (p:Patient)
OPTIONAL MATCH (p)-[:TREATED_BY]->(d:Doctor)
WITH p, d
WHERE d IS NULL
RETURN p;

// 30. Find patients older than 25
MATCH (p:Patient)
WHERE p.age > 25
RETURN p;

// 31. Find doctors whose names contain Priya
MATCH (d:Doctor)
WHERE d.name CONTAINS "Priya"
RETURN d;

// 32. Display patients in ascending order of age
MATCH (p:Patient)
RETURN p
ORDER BY p.age ASC;

// 33. Display patients in descending order of age
MATCH (p:Patient)
RETURN p
ORDER BY p.age DESC;

// 34. Display only the first patient
MATCH (p:Patient)
RETURN p
LIMIT 1;

// 35. Skip first patient and display remaining patients
MATCH (p:Patient)
RETURN p
SKIP 1;

// 36. Display distinct department names
MATCH (d:Department)
RETURN DISTINCT d.name;

// 37. Find patients whose age is greater than 20 and less than 30
MATCH (p:Patient)
WHERE p.age > 20 AND p.age < 30
RETURN p;

// 38. Find average age of patients
MATCH (p:Patient)
RETURN AVG(p.age);

// 39. Find youngest patient
MATCH (p:Patient)
RETURN MIN(p.age);

// 40. Find oldest patient
MATCH (p:Patient)
RETURN MAX(p.age);

// 41. Count patients treated by each doctor
MATCH (d:Doctor)<-[:TREATED_BY]-(p:Patient)
RETURN d.name, COUNT(p);

// 42. Find total number of departments
MATCH (d:Department)
RETURN COUNT(d);

// 43. Collect all patient names into a list
MATCH (p:Patient)
RETURN COLLECT(p.name);

// 44. Number of doctors working in each department
MATCH (d:Doctor)-[:WORKS_IN]->(dep:Department)
RETURN dep.name, COUNT(d) AS doctor_count
ORDER BY doctor_count DESC;

// 45. Complete path from Amit to Cardiology through his doctor
MATCH path = (p:Patient {name:"Amit"})-[:TREATED_BY]->(d:Doctor)-[:WORKS_IN]->(dep:Department {name:"Cardiology"})
RETURN path;

// 46. Find length of path from Amit to his department
MATCH path = (p:Patient {name:"Amit"})-[:TREATED_BY]->(:Doctor)-[:WORKS_IN]->(dep:Department)
RETURN LENGTH(path);

// 47. Return all nodes and relationships in Amit's treatment path
MATCH path = (p:Patient {name:"Amit"})-[:TREATED_BY]->(d:Doctor)-[:WORKS_IN]->(dep:Department)
RETURN NODES(path), RELATIONSHIPS(path);

// 48. Find shortest path between Amit and City Hospital
MATCH path = shortestPath(
    (p:Patient {name:"Amit"})-[*]-(h:Hospital {name:"City Hospital"})
)
RETURN path;

// 49. Create unique constraint on patient ID
CREATE CONSTRAINT patient_id_unique
FOR (p:Patient)
REQUIRE p.id IS UNIQUE;

// 50. Create unique constraint on doctor email
CREATE CONSTRAINT doctor_email_unique
FOR (d:Doctor)
REQUIRE d.email IS UNIQUE;

// 51. Display all constraints
SHOW CONSTRAINTS;

// 52. Create index on patient age
CREATE INDEX patient_age_index
FOR (p:Patient)
ON (p.age);

// 53. Display all indexes
SHOW INDEXES;

// 54. Drop index on patient age
DROP INDEX patient_age_index;

// 55. Drop unique constraint on patient ID
DROP CONSTRAINT patient_id_unique;

// 56. Patients treated by doctors in Cardiology or Neurology
MATCH (p:Patient)-[:TREATED_BY]->(d:Doctor)-[:WORKS_IN]->(dep:Department)
WHERE dep.name = "Cardiology" OR dep.name = "Neurology"
RETURN p;

// 57. Find patients not treated by Dr. Raj
MATCH (p:Patient)
WHERE NOT EXISTS {
    MATCH (p)-[:TREATED_BY]->(:Doctor {name:"Dr. Raj"})
}
RETURN p;

// 58. Find patients having more than one property
MATCH (p:Patient)
WHERE SIZE(KEYS(p)) > 1
RETURN p;

// 59. Use WITH to count patients treated by each doctor
MATCH (d:Doctor)<-[:TREATED_BY]-(p:Patient)
WITH d, COUNT(p) AS total_patients
WHERE total_patients > 0
RETURN d.name, total_patients;

// 60. Display doctor names and their departments using COLLECT()
MATCH (d:Doctor)-[:WORKS_IN]->(dep:Department)
RETURN d.name, COLLECT(dep.name) AS departments;