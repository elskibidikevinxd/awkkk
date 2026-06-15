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