#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>

int main() {
    pid_t pid = fork();
    
    if (pid == 0) {
        // This is the Child Process
        printf("This is the child process. PID: %d\n", getpid());
    } else if (pid > 0) {
        // This is the Parent Process
        printf("This is the parent process. PID: %d\n", getpid());
    } else {
        // Fork Failed
        printf("Fork failed!\n");
    }
    return 0;
}

