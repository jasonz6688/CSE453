#include <assert.h>
#include <errno.h>
#include <stdio.h>
#include <string.h>

#include "hugepagecheck.h"

int check_huge_page_status() {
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
