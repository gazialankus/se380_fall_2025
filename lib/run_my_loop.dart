void runMyLoop({required int howManyTimes}) {
  int i = 0;
  for (i = 0; i < howManyTimes; i++) {
    print('i = ${i + 2}');
  }
}
