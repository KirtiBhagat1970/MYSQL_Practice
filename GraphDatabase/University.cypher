
// Create Database
CREATE DATABASE University;

// Select Database
:USE University

// Create Students, Courses and Professor with relationships
CREATE
(s1:Student {name:"Arun", age:20}),
(s2:Student {name:"Bala", age:21}),

(c1:Course {name:"CSE"}),
(c2:Course {name:"IT"}),

(p1:Professor {name:"Dr. Smith"}),

(s1)-[:ENROLLED_IN]->(c1),
(s2)-[:ENROLLED_IN]->(c2),

(p1)-[:TEACHES]->(c1),
(p1)-[:TEACHES]->(c2);

// 1. Find all students and their enrolled courses
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)
RETURN s.name, c.name;

// 2. Find courses taught by Dr. Smith
MATCH (p:Professor {name:"Dr. Smith"})-[:TEACHES]->(c:Course)
RETURN c.name;

// 3. Find students enrolled in courses taught by Dr. Smith
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor {name:"Dr. Smith"})
RETURN s.name, c.name;

// 4. Find which course Bala enrolled in
MATCH (s:Student {name:"Bala"})-[:ENROLLED_IN]->(c:Course)
RETURN c.name;

// 5. Find all students enrolled in CSE
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course {name:"CSE"})
RETURN s.name;

// 6. Find all students enrolled in IT
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course {name:"IT"})
RETURN s.name;

// 7. Find professor teaching Arun's course
MATCH (s:Student {name:"Arun"})-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor)
RETURN p.name, c.name;

// 8. Show complete system details
MATCH (n)
RETURN n;

// 9. List all students
MATCH (s:Student)
RETURN s;

// 10. Drop Database
:USE system
DROP DATABASE University;
