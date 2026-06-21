void main() {
  List<int> elements = [1, 2, 4, 7, 7, 5];

  // Destructuring the record returned by the function
  var (secondMin, secondMax) = findSecondMinMaxWithSorting(elements);

  print("Via sorting -> Second Min: $secondMin, Second Max: $secondMax");

  var (secMin, secMax) = findSecondMinMaxByTraversing(elements);

  print("Via Traversal -> Second Min: $secMin, Second Max: $secMax");
}

(int min, int max) findSecondMinMaxWithSorting(List<int> elements) {
  // 1. Create the unique list and save it to a variable
  List<int> uniqueList = elements.toSet().toList();

  // 2. Sort that specific list
  uniqueList.sort();

  // 3. Return the elements using the correct index from the sorted unique list
  return (uniqueList[1], uniqueList[uniqueList.length - 2]);
}

(int, int) findSecondMinMaxByTraversing(List<int> elements) {
  if (elements.length < 2) return (-1, -1);

  // Initialize tracking variables using standard Dart max/min integers
  int max = -2147483648; // Alternately: elements[0]
  int secondMax = -2147483648;

  int min = 2147483647;
  int secondMin = 2147483647;

  // Single pass loop: O(N) time
  for (int num in elements) {
    // --- 1. Find Second Max ---
    if (num > max) {
      secondMax = max; // Old max becomes second max
      max = num; // Update max
    } else if (num > secondMax && num != max) {
      secondMax = num; // Update second max if it's unique
    }

    // --- 2. Find Second Min ---
    if (num < min) {
      secondMin = min; // Old min becomes second min
      min = num; // Update min
    } else if (num < secondMin && num != min) {
      secondMin = num; // Update second min if it's unique
    }
  }

  return (secondMin, secondMax);
}