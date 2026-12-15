stack = []

def push(item):
    stack.append(item)

def pop():
    return stack.pop() if stack else None


push(101)
push(102)
push(103)

print("Top:", stack[-1])
print("Undo:", pop())
print("Remaining:", stack)