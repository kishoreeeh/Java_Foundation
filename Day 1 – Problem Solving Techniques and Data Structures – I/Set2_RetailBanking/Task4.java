class ReviewQueue {
    String[] arr = new String[10];
    int front = 0, rear = 0, size = 0;

    void enqueue(String item) {
        arr[rear] = item;
        rear = (rear + 1) % arr.length;
        size++;
    }

    String dequeue() {
        String item = arr[front];
        front = (front + 1) % arr.length;
        size--;
        return item;
    }

    boolean isEmpty() {
        return size == 0;
    }
}

class AdjustmentStack {
    String[] arr = new String[10];
    int top = -1;

    void push(String item) {
        arr[++top] = item;
    }

    String pop() {
        return arr[top--];
    }

    boolean isEmpty() {
        return top == -1;
    }
}

public class Task4 {

    public static void main(String[] args) {
        ReviewQueue queue = new ReviewQueue();
        queue.enqueue("TXN-1001");
        queue.enqueue("TXN-1002");
        queue.enqueue("TXN-1003");

        System.out.println("Manual-Review Queue (FIFO):");
        while (!queue.isEmpty()) {
            System.out.println("  Reviewed " + queue.dequeue());
        }

        AdjustmentStack stack = new AdjustmentStack();
        stack.push("ADJ-1: -$25 Fee Waived");
        stack.push("ADJ-2: +$120 Credit");
        stack.push("ADJ-3: -$10 Correction");

        System.out.println("Reverse Last Adjustment (LIFO):");
        System.out.println("  Reversed: " + stack.pop());
        System.out.println("  Reversed: " + stack.pop());
    }
}


/*
output
Manual-Review Queue (FIFO):
  Reviewed TXN-1001
  Reviewed TXN-1002
  Reviewed TXN-1003
Reverse Last Adjustment (LIFO):
  Reversed: ADJ-3: -$10 Correction
  Reversed: ADJ-2: +$120 Credit

manual transaction reviews must happen in arrival order while adjustments undo the latest change
so i built a fifo review queue using a circular array and a lifo adjustment stack
queue processes the earliest transaction first and stack reverses the most recent adjustment
*/
