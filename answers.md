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
Task 3
Command:

awk -F',' '$3=="FINAL"{printf "%-10s %3s\n",$1,$4}' Lab03-data.csv

Result:

Jackson 169 Kenji 162 Shane 193 Noah 116 Lucia 200 Priya 159 Andrew 123 Diana 152 Maria 152 Eliza 141 Tomas 163 Sam 152 Ava 172 Chelsey 142
Task 4
Command:

awk -F',' 'NR>1 && $4<0.6*$5{count++} END{print count}' Lab03-data.csv

Result:

50

Explanation:

After skipping the header, the command checks if the score ($4) is less than 60% of the maximum value ($5). If true, it increments a counter, and the END block prints the total number of failing scores.


Explanation:

Setting a comma separator, the command filters rows where the third column is "FINAL". It then uses printf to format the output, left-justifying student names and right-justifying their scores.
Task 5
Command:

awk -f task5.awk Lab03-data.csv

Result:

Name Low High Average Q06 8 20 14.71 L05 17 50 38.21 WS 2 5 4.21 ... FINAL 116 200 156.86

Explanation:

The script groups rows by assignment name using arrays to track the lowest, highest, and total scores, plus a count. The END block then calculates and prints the summary with averages formatted to two decimal places.
Task 6
Command:

awk -f task6.awk Lab03-data.csv

Result:

Name Percent Grade Tomas 82.22 B Diana 62.08 D Andrew 73.69 C Lucia 89.53 B Kenji 86.45 B Chelsey 62.65 D Eliza 84.16 B Shane 93.12 A Noah 63.08 D Ava 81.43 B Maria 79.57 C Priya 71.04 C Jackson 78.64 C Sam 72.90 C

Explanation:

The script uses two arrays indexed by student name to track total earned points and maximum possible points. It calculates each student's percentage and uses an if/else chain to assign and print their final letter grade.
Task 7
Command:

./run.sh Lab03-data.csv

Result:

Name Percent Grade Andrew 73.69 C Ava 81.43 B Chelsey 62.65 D Diana 62.08 D Eliza 84.16 B Jackson 78.64 C Kenji 86.45 B Lucia 89.53 B Maria 79.57 C Noah 63.08 D Priya 71.04 C Sam 72.90 C Shane 93.12 A Tomas 82.22 B

Explanation:

The Bash script takes a filename as an argument to run task6.awk. It keeps the header row at the top while sorting the student rows alphabetically, and finally deletes any temporary files.
Bonus
Command:

awk -f task6.awk Lab03-data.csv

Result:

CLASS 77.18

Explanation:

The script sums up every student's percentage and tracks the total number of students. In the END block, it divides the total percentage by the student count to calculate and print the class average formatted to two decimal places.