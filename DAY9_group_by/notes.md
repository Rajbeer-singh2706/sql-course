## Day 8 gave you aggregates that squash all rows into one answer, 
 - such as the total number of orders. 

## Real questions usually ask for one answer per category: 
 - orders per customer, 
 - customers per city, 
 - revenue per order. 

That is what GROUP BY is for. 
Think of it as sorting rows into piles, then summarizing each pile.


## SQL does not run top to bottom. 
    * It runs: FROM ==> WHERE ==> GROUP BY ==>SELECT ==> ORDER BY. 
That is why WHERE can filter rows before grouping,


### Q) why aggregates cannot be used in WHERE, and 
### Q) why ORDER BY may use an aggregate or a SELECT alias. 
(Filtering the groups themselves comes tomorrow with HAVING.)