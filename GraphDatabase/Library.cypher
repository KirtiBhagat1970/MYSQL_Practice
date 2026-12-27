/* 1. Library Management:
Question: "Create a graph for a library where:
• There are three books: 'Harry Potter', 'Lord of the Rings', and 'The Hobbit'
• There are four members: Emma, Jack, Sophie, and David
• Emma has borrowed 'Harry Potter' and 'The Hobbit'
• Jack has borrowed 'Lord of the Rings'
• Sophie has borrowed 'Harry Potter'
• David hasn't borrowed any books
• Include book genres, member joining dates, and borrowing dates

Execute the following Queries:
1. Find all books borrowed by Emma
2. Find members who haven't borrowed any books
3. Find books that have been borrowed more than once
4. Find the most recent borrower for each book
5. Find all members who borrowed "Harry Potter"
6. Find members who borrowed more than one book
7.Find members who joined after a specific date
8. Drop Database */



// 1. CREATE DATABASE


CREATE DATABASE Library;

// Select database
:USE Library


// 2. CREATE BOOKS AND MEMBERS


CREATE
(b1:Book {title:"Harry Potter", genre:"Fantasy"}),
(b2:Book {title:"Lord of the Rings", genre:"Adventure"}),
(b3:Book {title:"The Hobbit", genre:"Fantasy"}),

(m1:Member {name:"Emma", joiningDate:date("2024-01-10")}),
(m2:Member {name:"Jack", joiningDate:date("2024-03-15")}),
(m3:Member {name:"Sophie", joiningDate:date("2024-06-20")}),
(m4:Member {name:"David", joiningDate:date("2025-02-10")}),

(m1)-[:BORROWED {borrowingDate:date("2025-01-05")}]->(b1),
(m1)-[:BORROWED {borrowingDate:date("2025-02-10")}]->(b3),
(m2)-[:BORROWED {borrowingDate:date("2025-03-15")}]->(b2),
(m3)-[:BORROWED {borrowingDate:date("2025-04-20")}]->(b1);



// 3. DISPLAY COMPLETE GRAPH

MATCH (n)
RETURN n;


// Q1. FIND ALL BOOKS BORROWED BY EMMA


MATCH (m:Member {name:"Emma"})-[:BORROWED]->(b:Book)
RETURN b;


// Q2. MEMBERS WHO HAVEN'T BORROWED BOOKS


MATCH (m:Member)
WHERE NOT (m)-[:BORROWED]->()
RETURN m;


// Q3. BOOKS BORROWED MORE THAN ONCE


MATCH (m:Member)-[:BORROWED]->(b:Book)
WITH b, COUNT(m) AS total
WHERE total > 1
RETURN b.title, total;



// Q4. MOST RECENT BORROWER FOR EACH BOOK


MATCH (m:Member)-[r:BORROWED]->(b:Book)
WITH b, m, r
ORDER BY r.borrowingDate DESC
WITH b, COLLECT({
    member:m.name,
    date:r.borrowingDate
})[0] AS latest
RETURN b.title, latest.member, latest.date;


// Q5. MEMBERS WHO BORROWED HARRY POTTER


MATCH (m:Member)-[:BORROWED]->(b:Book {title:"Harry Potter"})
RETURN m.name;



// Q6. MEMBERS WHO BORROWED MORE THAN ONE BOOK


MATCH (m:Member)-[:BORROWED]->(b:Book)
WITH m, COUNT(b) AS total
WHERE total > 1
RETURN m.name, total;


// Q7. MEMBERS WHO JOINED AFTER 1 MARCH 2024

MATCH (m:Member)
WHERE m.joiningDate > date("2024-03-01")
RETURN m.name, m.joiningDate;



// Q8. DROP DATABASE


// Run separately after completing all queries

:USE system
DROP DATABASE Library;
