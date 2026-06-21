void main() {
  List<int> sortedArray = [1, 2, 3, 4, 5];
  List<int> unSortedArray = [5, 4, 6, 7, 8];

  // Brute Force approach 
  findIsArraySortedBruteForce(sortedArray);
  findIsArraySortedOptimal(sortedArray);

  // Optmial approach 
  findIsArraySortedBruteForce(unSortedArray);
  findIsArraySortedOptimal(unSortedArray);
}

void findIsArraySortedBruteForce(List<int> array) {
  for (int i = 0; i < array.length; i++) {
    // Check every element that comes AFTER index i
    for (int j = i + 1; j < array.length; j++) {
      // If a later element is smaller than the current element, it's NOT sorted
      if (array[j] < array[i]) {
        print("Not sorted");
        return;
      }
    }
  }
  // If we checked all pairs and found no violations, it IS sorted
  print("Yes, sorted");
  return;
}

void findIsArraySortedOptimal(List<int> array) {
  // Go from index 0 up to the second-to-last element
  for (int i = 0; i < array.length - 1; i++) {
    // If the current element is greater than the next element, it fails
    if (array[i] > array[i + 1]) {
      print("Not sorted");
      return;
    }
  }

  print("Yes, sorted");
  return;
}
