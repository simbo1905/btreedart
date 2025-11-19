# B-Tree Library for Dart

A comprehensive B+tree implementation in Dart, translated from a C reference implementation. This library provides an efficient, ordered key-value store with O(log n) search, insertion, and deletion operations.

## Features

- **B+Tree Structure**: A self-balancing tree data structure that maintains sorted data
- **Generic Keys**: Supports any comparable data type (int, double, String, DateTime, etc.)
- **Efficient Operations**: O(log n) search, insertion, and deletion
- **Self-Balancing**: Automatically maintains balance during operations
- **Full CRUD Operations**: Create, Read, Update, and Delete functionality
- **Well-Tested**: Comprehensive test suite included

## Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  btree: ^1.0.0
```

Or use `dart pub add btree`

## Usage

### Basic Example

```dart
import 'package:btree/btree.dart';

void main() {
  // Create a B-tree with minimum degree 3 (t=3, max keys = 5)
  final tree = BTree(minDegree: 3);

  // Insert elements
  tree.insert(10);
  tree.insert(20);
  tree.insert(5);
  tree.insert(15);

  // Search for elements
  print(tree.contains(10)); // true
  print(tree.contains(99)); // false

  // Delete elements
  tree.remove(10);
  print(tree.contains(10)); // false
}
```

### Creating from Iterable

```dart
void main() {
  final elements = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  final tree = BTree<int>.fromIterable(elements, minDegree: 3);
  
  print(tree.contains(5)); // true
  print(tree.contains(99)); // false
}
```

### Using Different Key Types

```dart
void main() {
  // Works with any Comparable type
  final stringTree = BTree(minDegree: 3);
  stringTree.insert('apple');
  stringTree.insert('banana');
  
  final doubleTree = BTree(minDegree: 3);
  doubleTree.insert(1.5);
  doubleTree.insert(2.7);
}
```

## API Reference

### BTree Class

#### Constructor

```dart
BTree({int minDegree = 3})
```

Creates a new B-tree with the specified minimum degree.

- `minDegree`: The minimum degree (t) - default: 3
  - Max keys per node: 2t - 1
  - Min keys per node: t - 1 (except root)

#### Methods

| Method | Description | Complexity |
|--------|-------------|------------|
| `insert(key)` | Insert a key into the tree | O(log n) |
| `contains(key)` | Check if a key exists in the tree | O(log n) |
| `remove(key)` | Remove a key from the tree | O(log n) |
| `toString()` | Display tree structure | O(n) |

#### Factory Constructors

```dart
BTree.fromIterable(Iterable elements, {int minDegree = 3})
```

Creates a B-tree and inserts all elements from the iterable.

## Implementation Details

This implementation is based on the B+tree data structure with the following characteristics:

- **Root**: Contains at least 1 key and at least 2 children (unless it's a leaf)
- **Internal Nodes**: Contain between t-1 and 2t-1 keys
- **Leaves**: All leaves are at the same level and contain actual data
- **Next Pointer**: Leaf nodes are linked for efficient range queries

### From C to Dart Translation

This Dart implementation is translated from a C reference implementation, maintaining the core B+tree algorithms while adapting to Dart's:

- Type safety with generics
- Memory management (no manual malloc/free)
- Object-oriented design patterns
- Dart idioms and best practices

## Testing

Run the test suite:

```bash
dart test
```

The test suite includes:
- Insertion tests (single, multiple, duplicates, splits)
- Search tests (existing/non-existing keys, multi-level trees)
- Deletion tests (leaf removal, tree reorganization, merges)
- Edge cases (minimum degree variations, different key types)

## Example

See `example/main.dart` for a comprehensive example demonstrating:
- Basic insertion, search, and deletion
- Tree visualization through toString()
- Large-scale operations
- In-order traversal

## Performance

- **Search**: O(log n)
- **Insertion**: O(log n) with potential splits
- **Deletion**: O(log n) with potential merges/borrows
- **Space**: O(n)

## License

This is a reference implementation adapted from public domain C code.

## Contributing

Contributions are welcome! Please ensure:
- All tests pass: `dart test`
- Code follows Dart style guidelines
- New features include tests

## References

- Original C implementation: https://www.geeksforgeeks.org/c/implementation-of-b-plus-tree-in-c/
- B+Tree Algorithm: Donald Knuth's "The Art of Computer Programming"
- B+Tree visualization: https://www.cs.usfca.edu/~galles/visualization/BPlusTree.html