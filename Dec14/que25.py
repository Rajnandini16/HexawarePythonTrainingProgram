x = 10 

def display():
    global x
    y = 20 
    print("Global variable =", x)
    print("Local variable =", y)
    x = 30
    print("Modified global variable =", x)

display()
print("Global variable outside function =", x)