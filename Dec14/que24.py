employee_ids = [101, 102, 103, 104, 105]
search_id = int(input("Enter employee ID to search: "))

for id in employee_ids:
    if id == search_id:
        print("Employee ID found")
        break
else:
    print("Employee ID not found")