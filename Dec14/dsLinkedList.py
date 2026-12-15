class Node:
    def __init__(self, data, next=None):
        self.data = data
        self.next = next


head = Node(101, Node(102, Node(103)))

head = Node(100, head)

current = head

while current is not None:
    print(current.data)
    current = current.next