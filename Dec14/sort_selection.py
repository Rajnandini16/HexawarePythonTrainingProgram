def selection_sort(a):
    n = len(a)

    for i in range(n - 1):
        m = i

        for j in range(i + 1, n):
            if a[j] < a[m]:
                m = j

        if m != i:
            a[i], a[m] = a[m], a[i]

    return a


print(selection_sort([5, 3, 4, 1, 2]))