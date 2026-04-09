Data Analyst Assignment Submitted by - N Trinay

Phase 1 - SQL:
This phase contains 2 questions: (1) hotel and (2) clinic

(1) hotel  
We are required to solve the following questions:  
1. For every user in the system, get the user_id and last booked room_no  
2. Get booking_id and total billing amount of every booking created in November, 2021  
3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000  
4. Determine the most ordered and least ordered item of each month of year 2021  
5. Find the customers with the second highest bill value of each month of year 2021  

For this, we first created the hotel database using the given schema (users, bookings, booking_commercials, items).  
Since the provided data was incomplete, additional sample data was created to ensure all queries return meaningful results.

While solving:
- Joins were used to connect multiple tables  
- Aggregation functions like SUM were used to calculate billing amounts  
- HAVING clause was used to filter aggregated results  
- Window functions like RANK were used for ranking-based questions  
- Since SQLite was used, strftime() was used instead of MONTH/YEAR  

All queries were tested and verified using SQLite in VS Code.

---

(2) clinic  
We are required to solve the following questions:  
1. Find the revenue we got from each sales channel in a given year  
2. Find top 10 the most valuable customers for a given year  
3. Find month wise revenue, expense, profit, status (profitable / not-profitable) for a given year  
4. For each city find the most profitable clinic for a given month  
5. For each state find the second least profitable clinic for a given month  

For this, a clinic database was created using the tables: clinics, customer, clinic_sales, and expenses.  

Additional data was added to ensure:
- Multiple clinics exist in the same city/state  
- Profit calculations are meaningful  
- Ranking queries (especially Q5) return proper output  

While solving:
- GROUP BY was used for revenue aggregation  
- CTEs (Common Table Expressions) were used to calculate revenue and expenses separately  
- Profit was calculated as Revenue - Expenses  
- CASE statement was used to determine profit status  
- RANK function was used for most/least profitable clinics  

---

Phase 2 - Spreadsheet (Excel):

This phase involved working with two sheets: ticket and feedbacks.

Task 1:
Populate the ticket_created_at column in the feedbacks sheet using the created_at column from the ticket sheet.

This was done using XLOOKUP (or VLOOKUP where needed), using cms_id as the common key between both sheets.

Task 2:
Find outlet-wise count of tickets created and closed:
a) on the same day  
b) in the same hour  

To achieve this:
- Helper columns were created in the ticket sheet  
- Same Day was calculated using INT(created_at) = INT(closed_at)  
- Same Hour was calculated using AND(INT(created_at)=INT(closed_at), HOUR(created_at)=HOUR(closed_at))  

Counts were then calculated using COUNTIFS and also verified using Pivot Tables for better visualization.

---

Phase 3 - Python:

This phase includes two problems.

1) Time Conversion  
A function was written to convert minutes into a human-readable format (hours and minutes).  
Integer division and modulus were used to calculate hours and remaining minutes.

Example:
130 → 2 hrs 10 minutes  

2) Remove Duplicates from String  
A string was processed using a loop to remove duplicate characters.  
A result string was built manually by checking if a character already exists before adding it.

Example:
"programming" → "progamin"  

---

Tools Used:
- SQLite (via VS Code) for SQL  
- Microsoft Excel for spreadsheet tasks  
- Python (VS Code) for programming  

---
