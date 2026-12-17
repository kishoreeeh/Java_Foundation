import java.util.*;

class MyOrderStack {
    String[] arr = new String[20];
    int top = -1;

    void push(String val) {
        arr[++top] = val;
    }

    String pop() {
        return arr[top--];
    }

    boolean isEmpty() {
        return top == -1;
    }
}

class MyDispatchQueue {
    String[] arr = new String[20];
    int front = 0, rear = 0, size = 0;

    void enqueue(String val) {
        arr[rear] = val;
        rear = (rear + 1) % arr.length;
        size++;
    }

    String dequeue() {
        String val = arr[front];
        front = (front + 1) % arr.length;
        size--;
        return val;
    }

    boolean isEmpty() {
        return size == 0;
    }
}

public class Task4 {

    public static void main(String[] args) {
        MyOrderStack customStack = new MyOrderStack();
        customStack.push("Edit 1: Address changed");
        customStack.push("Edit 2: Quantity 1 -> 2");
        System.out.println("Custom Stack Undo: " + customStack.pop());

        Stack<String> builtInStack = new Stack<>();
        builtInStack.push("Edit 1: Address changed");
        builtInStack.push("Edit 2: Quantity 1 -> 2");
        System.out.println("Built-in Stack Undo: " + builtInStack.pop());

        MyDispatchQueue customQueue = new MyDispatchQueue();
        customQueue.enqueue("Order 101");
        customQueue.enqueue("Order 102");
        System.out.println("Custom Queue Dispatch: " + customQueue.dequeue());

        Queue<String> builtInQueue = new LinkedList<>();
        builtInQueue.add("Order 101");
        builtInQueue.add("Order 102");
        System.out.println("Built-in Queue Dispatch: " + builtInQueue.poll());
    }
}


output
Custom Stack Undo: Edit 2: Quantity 1 -> 2
Built-in Stack Undo: Edit 2: Quantity 1 -> 2
Custom Queue Dispatch: Order 101
Built-in Queue Dispatch: Order 101
