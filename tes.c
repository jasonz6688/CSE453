int main() {
  int* b = (int*) 0xDEADBEEF;
  for (int i = 0; i < 1000; i++) {
    int a = *b;
  }
}
