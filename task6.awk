BEGIN {
    FS=","
}

NR > 1 {

    student = $1

    earned[student] += $4
    possible[student] += $5
}

END {

    printf "%-10s %-10s %-5s\n", "Name", "Percent", "Grade"

    totalPercent = 0
    students = 0

    for (s in earned) {

        percent = (earned[s] / possible[s]) * 100

        totalPercent += percent
        students++

        if (percent >= 90)
            grade = "A"
        else if (percent >= 80)
            grade = "B"
        else if (percent >= 70)
            grade = "C"
        else if (percent >= 60)
            grade = "D"
        else
            grade = "E"

        printf "%-10s %-10.2f %-5s\n",
               s, percent, grade
    }

    classAvg = totalPercent / students

    printf "%-10s %.2f\n", "CLASS", classAvg
}