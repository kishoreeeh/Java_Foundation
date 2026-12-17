class WalkInQueue {
    String[] arr = new String[10];
    int front = 0, rear = 0, size = 0;

    void enqueue(String token) {
        arr[rear] = token;
        rear = (rear + 1) % arr.length;
        size++;
    }

    String dequeue() {
        String token = arr[front];
        front = (front + 1) % arr.length;
        size--;
        return token;
    }

    boolean isEmpty() {
        return size == 0;
    }
}

class RecentPatientsStack {
    String[] arr = new String[10];
    int top = -1;

    void push(String patient) {
        arr[++top] = patient;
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
        WalkInQueue queue = new WalkInQueue();
        queue.enqueue("Token #101 - Aarav");
        queue.enqueue("Token #102 - Priya");
        queue.enqueue("Token #103 - Rohan");

        System.out.println("Walk-In Token Line (FIFO):");
        while (!queue.isEmpty()) {
            System.out.println("  Called: " + queue.dequeue());
        }

        RecentPatientsStack stack = new RecentPatientsStack();
        stack.push("Patient #2001 - Ananya");
        stack.push("Patient #2045 - Vikram");
        stack.push("Patient #2099 - Meera");

        System.out.println("Recent Patients Viewed (LIFO):");
        while (!stack.isEmpty()) {
            System.out.println("  Viewed: " + stack.pop());
        }
    }
}


/*
output
Walk-In Token Line (FIFO):
  Called: Token #101 - Aarav
  Called: Token #102 - Priya
  Called: Token #103 - Rohan
Recent Patients Viewed (LIFO):
  Viewed: Patient #2099 - Meera
  Viewed: Patient #2045 - Vikram
  Viewed: Patient #2001 - Ananya

walk in patients must be called in token order while doctors review recent files in reverse
so i built a fifo walk in queue for tokens and a lifo stack for recently viewed patients
the queue calls token 101 first and the stack shows the last viewed patient first
*/
