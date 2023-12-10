#include <assert.h>
#include <errno.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#include <sys/mman.h>

#include "hugepagecheck.h"

int check_status_file() {
  FILE* huge_page_enabled = fopen(STATUS_FILE, "r");
  if (huge_page_enabled == NULL) {
    perror(NULL);
    return -1;
  }
 
  char all_status[MESSAGE_SIZE];
  if (fread(all_status, 1, MESSAGE_SIZE, huge_page_enabled) != MESSAGE_SIZE) {
    printf("Error reading hugepage info file.");
    fclose(huge_page_enabled);
    return -1;
  }

  char* end_ptr = strstr(all_status, "]");
  if (end_ptr == NULL) {
    printf("Error parsing hugepage info file.");
    fclose(huge_page_enabled);
    return -1;
  }
  *end_ptr = '\0';

  char* status = strstr(all_status, "[") + 1;
  if (status == NULL) {
    printf("Error parsing hugepage info file.");
    fclose(huge_page_enabled);
    return -1;
  }

  printf("HUGE PAGE STATUS: %s\n", status);
  fclose(huge_page_enabled);

  return strcmp(status, "always") == 0;
}

int check_pid_file() {
  int* ptr;
  if (posix_memalign((void**) &ptr, 1 << 21, 1 << 21) != 0) {
    return -1;
  }
  madvise((void*) ptr, 1 << 21, MADV_HUGEPAGE);
  ptr[0] = 0;

  if (geteuid() != 0) {
    free(ptr);
    return -1;
  }

  int pid = (int) getpid();
  char proc_filename[35];
  proc_filename[0] = '\0';
  strcat(proc_filename, "/proc/");
  sprintf(proc_filename + 6, "%d", pid);
  strcat(proc_filename, "/pagemap");

  FILE* proc_mmap = fopen(proc_filename, "r");
  if (proc_mmap == NULL) {
    perror(NULL);
    return -1;
  }

  ptr[0] = 0;
  
  uint64_t pagemap_val;
  uint64_t test;
  assert(fseek(proc_mmap, ((long) ptr / (1 << 12)) * 8, SEEK_SET) == 0);
  assert(fread(&pagemap_val, 8, 1, proc_mmap) == 1);
  assert(fread(&test, 8, 1, proc_mmap) == 1);
  printf("PFN: %lx, %lx\n", pagemap_val & 0x007FFFFFFFFFFFFF, test & 0x7FFFFFFFFFFFFF);
  if (pagemap_val & ((long) 1 << 63)) {
    printf("PRESENT");
    for (int i = 0; i < 2 << 9; i++) {
      // CHECK ALL PAGES HAVE SAME STARTING PFN
      // FIGURE OUT small endian or big endian
    }

    return 1;
  }

  return -1;
}

int check_huge_page_status() {
  int result = 0; // check_status_file();
  if (result != -1) {
    // return result;
  }

  result = check_pid_file();
  if (result != -1) {
    return result;
  }

  return -1;
}
