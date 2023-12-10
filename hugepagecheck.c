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
  printf("\nCHECKING HUGE PAGES STATUS FILE\n");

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

  return strcmp(status, "always") == 0 || strcmp(status, "madvise") == 0;
}

int check_pid_file() {
  printf("\nCHECKING WHETHER CAN ALLOCATE HUGE PAGE\n");

  int* ptr;
  if (posix_memalign((void**) &ptr, 1 << 21, 1 << 21) != 0) {
    return -1;
  }
  madvise((void*) ptr, 1 << 21, MADV_HUGEPAGE);
  ptr[0] = 0;

  if (geteuid() != 0) {
    printf("PROCESS DOES NOT HAVE ROOT PRIVILEDGE\n");
    free(ptr);
    return -1;
  }

  int pid = (int) getpid();
  char proc_mmap_filename[35];
  proc_mmap_filename[0] = '\0';
  strcat(proc_mmap_filename, "/proc/");
  sprintf(proc_mmap_filename + 6, "%d", pid);
  strcat(proc_mmap_filename, "/pagemap");

  FILE* proc_mmap_file = fopen(proc_mmap_filename, "r");
  if (proc_mmap_file == NULL) {
    perror(NULL);
    free(ptr);
    return -1;
  }

  ptr[0] = 0;
  
  uint64_t pagemap_data;
  assert(fseek(proc_mmap_file, ((long) ptr / (1 << 12)) * 8, SEEK_SET) == 0);
  assert(fread(&pagemap_data, 8, 1, proc_mmap_file) == 1);
  fclose(proc_mmap_file);

  int64_t first_pfn = pagemap_data & 0x007FFFFFFFFFFFFF;
  if ((pagemap_data & ((long) 1 << 63)) == 0) {
    free(ptr);
    return -1;
  }

  printf("FIRST PAGE PRESENT\n");
  printf("FIRST PAGE PFN: 0x%lx\n", first_pfn);

  FILE* page_flags_file = fopen("/proc/kpageflags", "r");
  if (page_flags_file == NULL) {
    free(ptr);
    perror(NULL);
    return -1;
  }

  uint64_t pagemap_flags;
  assert(fseek(page_flags_file, first_pfn * 8, SEEK_SET) == 0);
  assert(fread(&pagemap_flags, 8, 1, page_flags_file) == 1);
  fclose(page_flags_file);
  free(ptr);

  printf("PAGE FLAGS: 0x%lx\n", pagemap_flags);

  if (pagemap_flags & 0x400000) {
      printf("USES HUGE PAGES");
      return 1;
  }

  return 0;
}

int check_huge_page_status() {
  printf("CHECKING IF SYSTEM USES HUGE PAGES!\n");
  int result = check_status_file();
  if (result != -1) {
    return result;
  }

  result = check_pid_file();
  if (result != -1) {
    return result;
  }

  return -1;
}
