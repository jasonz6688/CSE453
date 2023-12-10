#ifndef HUGEPAGECHECK
#define HUGEPAGECHECK

#define MESSAGE_SIZE 23
#define HUGE_PAGE_SIZE (1 << 21)
#define STATUS_FILE "/sys/kernel/mm/transparent_hugepage/enabled"

int check_huge_page_status();

#endif
