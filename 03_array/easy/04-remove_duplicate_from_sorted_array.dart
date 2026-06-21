void main() {
  List<int> arr = [1, 1, 2, 2, 2, 3, 3];
  List<int> arr2 = [1, 1, 1, 2, 2, 3, 3, 3, 3, 4, 4];
  // Brute force
  int k = removeDuplicateBruteForce(arr);
  print("Number of unique elements: $k");
  print("Modified array: $arr");

  // Optimal
  int length = removeDuplicatesOptimal(arr2);
  print("Number of unique elements: $length");
  print("Modified array: $arr2");
}

int removeDuplicateBruteForce(List<int> arr) {
  // 1. Store unique elements in a Set: O(N) time & O(N) space
  Set<int> uniqueSet = arr.toSet();

  // 2. Modify the original array in-place by overwriting the first 'k' positions
  int index = 0;
  for (int num in uniqueSet) {
    arr[index] = num;
    index++;
  }

  // 3. Return the count of unique elements
  return uniqueSet.length;
}

int removeDuplicatesOptimal(List<int> arr) {
  if (arr.isEmpty) return 0;

  int i = 0; // The slow pointer tracking unique slots

  // j is the fast pointer exploring the rest of the array
  for (int j = 1; j < arr.length; j++) {
    // If we find a number that is NOT a duplicate of our current unique number
    if (arr[j] != arr[i]) {
      i++; // Move our unique slot forward
      arr[i] = arr[j]; // Overwrite it with the new unique number
    }
  }

  // The number of unique elements is the index 'i' plus 1
  return i + 1;
}
