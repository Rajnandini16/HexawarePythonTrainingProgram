def quick_sort(a, low, high):
    if low < high:
        pivot = a[high]
        i = low

        for j in range(low, high):
            if a[j] <= pivot:
                a[i], a[j] = a[j], a[i]
                i += 1

        a[i], a[high] = a[high], a[i]

        quick_sort(a, low, i - 1)
        quick_sort(a, i + 1, high)


a = [5, 3, 4, 1, 2]

quick_sort(a, 0, len(a) - 1)

print(a)