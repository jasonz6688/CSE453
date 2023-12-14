#define _GNU_SOURCE // enable using sched related definitions (compiler flag)

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
#include <sched.h>
#include <err.h>
#include <pthread.h>
#include <x86intrin.h>
#include <stdint.h>

// parameters
#define PARENT_CPU 0
#define CHILD_CPU 14
#define BUFFER_LEN 1024

#define get_time_cc __rdtsc

void memset_count_up(int* start, int len, int target);
long timespec_to_ns(struct timespec*);
int count_cpus();
int* use_memory();
void* child_thread(void*);
long get_time_ns();

pthread_mutex_t mutex;
pthread_cond_t cv;

int main(int argc, char** argv) {
    struct timespec res_ts;
    clock_getres(CLOCK_REALTIME, &res_ts);
    printf("Clock res: %ld\n", timespec_to_ns(&res_ts));

    int num_cpus = count_cpus();
    if (num_cpus == -1) {
        printf("Unable to find system CPU count via sysconf\n");
    } else {
        printf("System has %d CPUs generally available\n", count_cpus());
    }

    // base timing offset
    printf("Base measuring delay: %ldns\n", get_time_ns() - get_time_ns());
    printf("Base measuring cycles: %lld cycles\n", get_time_cc() - get_time_cc());

    cpu_set_t cpu;
    CPU_ZERO(&cpu);
    CPU_SET(PARENT_CPU, &cpu);
    if (sched_setaffinity(getpid(), sizeof(cpu), &cpu) == -1)
        err(EXIT_FAILURE, "sched_setaffinity");

    pthread_t c_thread;
    pthread_attr_t attr;

    pthread_mutex_init(&mutex, NULL); // init default mutex
    pthread_cond_init(&cv, NULL); // init default condvar

    int* memory = NULL;
    // args to child thread func
    void* t_args[] = { &memory, (void*) (long) num_cpus };

    pthread_attr_init(&attr);
    pthread_attr_setdetachstate(&attr, PTHREAD_CREATE_JOINABLE);
    pthread_create(&c_thread, &attr, child_thread, (void*) t_args);

    pthread_mutex_lock(&mutex);
    while (memory == NULL)
        pthread_cond_wait(&cv, &mutex);

    pthread_mutex_unlock(&mutex);
    printf("\nParent Thread on CPU %d\n", PARENT_CPU);

    // use mfence to prevent CPU reordering timing instructions
    // around the instruction we want to time
    long start = get_time_cc();
    __asm__ volatile ("mfence" ::: "memory");
    memory[0] = 12;
    __asm__ volatile ("mfence" ::: "memory");
    long end = get_time_cc();

    printf("Time to access child thread memory: %ld cycles\n", end - start);

    free(memory);

    pthread_attr_destroy(&attr);
    pthread_mutex_destroy(&mutex);
    pthread_cond_destroy(&cv);
}

void* child_thread(void* r) {
    pthread_mutex_lock(&mutex);
    void** args = (void**) r;
    int** receiver = (int**) args[0];
    long num_cpus = (long) args[1];
    // int thread_cpu = CHILD_CPU;
    // The last CPU could be a safe bet to not be on
    // the same physical core as the first CPU
    int thread_cpu = num_cpus - 1;

    printf("\nChild Thread on CPU %d\n", thread_cpu);

    cpu_set_t cpu;
    CPU_ZERO(&cpu);
    CPU_SET(thread_cpu, &cpu);

    if (sched_setaffinity(getpid(), sizeof(cpu), &cpu) == -1)
        printf("ERROR Child thread failed to set CPU affinity, results may be invalid");

    *receiver = use_memory();
    pthread_cond_broadcast(&cv);

    pthread_mutex_unlock(&mutex);
    pthread_exit(NULL);
}

int* use_memory() {
    int* memory = (int*) calloc(BUFFER_LEN, sizeof(int));

    memset_count_up(memory, BUFFER_LEN, 10000);

    long start = get_time_cc();
    __asm__ volatile ("mfence" ::: "memory");
    memory[0] = 12;
    __asm__ volatile ("mfence" ::: "memory");
    long end = get_time_cc();

    printf("Time to access memory: %ld cycles\n", end - start);
    __builtin___clear_cache(memory, memory + BUFFER_LEN);
    __asm__ volatile ("mfence" ::: "memory");

    return memory;
}

void memset_count_up(int* start, int len, int target) {
    while (start[len - 1] != target) {
        for (int i = 0; i < len; i++) {
            // start[i] += 1;
            // make the code more verbose so the memory accesses are clearer
            int tmp = start[i];
            *(start + i) = tmp + 1;
        }
    }
}

inline long timespec_to_ns(struct timespec* ts) {
    return ts->tv_sec * 1e9 + ts->tv_nsec;
}

int count_cpus() {
    return sysconf(_SC_NPROCESSORS_ONLN); // equivalent to get_nprocs() from sys/sysinfo.h
}

inline long get_time_ns() {
    struct timespec ts;
    clock_gettime(CLOCK_REALTIME, &ts);
    return timespec_to_ns(&ts);
}