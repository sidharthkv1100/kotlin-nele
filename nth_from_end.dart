class Node {
  int data;
  Node? next;

  Node(this.data);
}

Node? findNthFromEnd(Node? head, int n) {
  if (head == null || n <= 0) return null;

  Node? fast = head;
  Node? slow = head;

  // Move fast pointer n steps ahead
  for (int i = 0; i < n; i++) {
    if (fast == null) return null; // n greater than list length
    fast = fast.next;
  }

  // Move both pointers until fast reaches the end
  while (fast != null) {
    slow = slow!.next;
    fast = fast.next;
  }

  return slow;
}

void main() {
  // Creating linked list: 10 -> 20 -> 30 -> 40 -> 50
  Node head = Node(10);
  head.next = Node(20);
  head.next!.next = Node(30);
  head.next!.next!.next = Node(40);
  head.next!.next!.next!.next = Node(50);

  int n = 2;

  Node? result = findNthFromEnd(head, n);

  if (result != null) {
    print("The $n-th element from the end is: ${result.data}");
  } else {
    print("Invalid input or list too short.");
  }
}
