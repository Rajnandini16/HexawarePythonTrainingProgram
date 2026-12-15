queue = []

def enqueue(item):
    queue.append(item)

def dequeue():
    return queue.pop(0) if queue else None


enqueue(101)
enqueue(102)
enqueue(103)

print("Admit:", dequeue())

enqueue(104)

print("Waitlist:", queue)