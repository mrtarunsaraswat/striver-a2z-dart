void main() {
  List elements = [2, 5, 1, 3, 0];

  int travese = findMaxElementInTheArrayViaTravese(elements);
  int sorting = findMaxElementInTheArrayViaSorting(elements);

  print("Via travese $travese");
  print("Via sorting $sorting");
}

int findMaxElementInTheArrayViaSorting(List elements) {
  elements.sort();
  return elements.last;
}

int findMaxElementInTheArrayViaTravese(List elements) {
  int max = 0;

  if (elements.isNotEmpty) {
    for (int i = 0; i < elements.length; i++) {
      if (elements[i] > max) {
        max = elements[i];
      }
    }
    return max;
  }
  return max;
}
