/* Adapted from Customer_Count.sql.

   The original query counts rows in sakila.customer, an external MySQL
   sample database on the author's machine. To run the same logic in
   isolation, we stand up a small mock `customer` table with the same
   shape, then run the author's count via PROC SQL. */

data customer;
  infile datalines dsd;
  input customer_id first_name :$20. last_name :$20. active;
  datalines;
1,MARY,SMITH,1
2,PATRICIA,JOHNSON,1
3,LINDA,WILLIAMS,1
4,JAMES,BROWN,0
5,ROBERT,JONES,1
6,JOHN,GARCIA,1
;
run;

/* Count the number of customers */
proc sql;
  select count(*) as customer_count
  from customer;
quit;
