Answers

Task 1

Command:
awk -F',' 'NR>1{count++} END{print count}' Lab03-data.csv

Result:

322

Explanation:

The comma is set as the separator, and NR>1 skips the header. A counter increments for each data row, and the END block prints the final total.
Task 2
Command:

awk -F',' 'NR>1{seen[$1]=1} END{print length(seen)}' Lab03-data.csv

Result:

14

Explanation:

Using a comma separator, student names are stored as unique keys in the seen array to automatically filter out duplicates. The END block then prints the total count of unique students.