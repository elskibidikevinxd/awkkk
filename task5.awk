BEGIN {
    FS=","
}

NR > 1 {

    ass = $3

    sum[ass] += $4
    count[ass]++

    if (!(ass in min) || $4 < min[ass])
        min[ass] = $4

    if (!(ass in max) || $4 > max[ass])
        max[ass] = $4
}

END {

    printf "%-10s %-10s %-10s %-10s\n", "Name", "Low", "High", "Average"

    for (a in sum) {

        avg = sum[a] / count[a]

        printf "%-10s %-10d %-10d %-10.2f\n",
               a, min[a], max[a], avg
    }
}