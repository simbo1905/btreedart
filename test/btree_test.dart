import 'package:btree/btree.dart';
import 'package:test/test.dart';

void main() {
  group('BTree', () {
    group('Insertion', () {
      test('should insert single element into empty tree', () {
        final tree = BTree(minDegree: 3);
        tree.insert(10);
        
        expect(tree.contains(10), isTrue);
      });

      test('should insert multiple elements maintaining order', () {
        final tree = BTree(minDegree: 3);
        final elements = [10, 20, 5, 1, 15, 30];
        
        for (final element in elements) {
          tree.insert(element);
        }
        
        for (final element in elements) {
          expect(tree.contains(element), isTrue);
        }
      });

      test('should handle duplicate keys', () {
        final tree = BTree(minDegree: 3);
        tree.insert(10);
        tree.insert(10);
        
        expect(tree.contains(10), isTrue);
      });

      test('should create appropriate structure for split', () {
        final tree = BTree(minDegree: 3);
        final elements = [1, 2, 3, 4, 5, 6];
        
        for (final element in elements) {
          tree.insert(element);
        }
        
        for (final element in elements) {
          expect(tree.contains(element), isTrue);
        }
      });
    });

    group('Search', () {
      test('should find existing keys', () {
        final tree = BTree(minDegree: 3);
        final elements = [10, 20, 5, 15, 30];
        
        for (final element in elements) {
          tree.insert(element);
        }
        
        for (final element in elements) {
          expect(tree.contains(element), isTrue);
        }
      });

      test('should not find non-existing keys', () {
        final tree = BTree(minDegree: 3);
        final elements = [10, 20, 5, 15, 30];
        
        for (final element in elements) {
          tree.insert(element);
        }
        
        expect(tree.contains(25), isFalse);
        expect(tree.contains(100), isFalse);
        expect(tree.contains(-5), isFalse);
      });

      test('should search in tree with multiple levels', () {
        final tree = BTree(minDegree: 3);
        final elements = List.generate(20, (i) => i * 3);
        
        for (final element in elements) {
          tree.insert(element);
        }
        
        for (final element in elements) {
          expect(tree.contains(element), isTrue);
        }
        
        expect(tree.contains(25), isFalse);
      });
    });

    group('Deletion', () {
      test('should delete leaf key', () {
        final tree = BTree(minDegree: 3);
        final elements = [1, 2, 3, 4, 5];
        
        for (final element in elements) {
          tree.insert(element);
        }
        
        tree.remove(3);
        
        expect(tree.contains(3), isFalse);
        expect(tree.contains(1), isTrue);
        expect(tree.contains(2), isTrue);
        expect(tree.contains(4), isTrue);
        expect(tree.contains(5), isTrue);
      });

      test('should delete key and reorganize tree', () {
        final tree = BTree(minDegree: 3);
        final elements = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
        
        for (final element in elements) {
          tree.insert(element);
        }
        
        tree.remove(5);
        
        expect(tree.contains(5), isFalse);
        
        for (final element in elements.where((e) => e != 5)) {
          expect(tree.contains(element), isTrue);
        }
      });

      test('should handle deletion of non-existent key', () {
        final tree = BTree(minDegree: 3);
        final elements = [1, 2, 3, 4, 5];
        
        for (final element in elements) {
          tree.insert(element);
        }
        
        expect(() => tree.remove(10), returnsNormally);
      });

      test('should delete root-key when it causes merge', () {
        final tree = BTree(minDegree: 3);
        final elements = [1, 2, 3, 4, 5, 6, 7, 8];
        
        for (final element in elements) {
          tree.insert(element);
        }
        
        tree.remove(4);
        
        // Should still be able to find all remaining elements
        final remaining = elements.where((e) => e != 4);
        for (final element in remaining) {
          expect(tree.contains(element), isTrue);
        }
      });
    });

    group('Tree construction', () {
      test('should create tree from iterable', () {
        final elements = [5, 2, 8, 1, 9, 3, 7];
        final tree = BTree.fromIterable(elements, minDegree: 3);
        
        for (final element in elements) {
          expect(tree.contains(element), isTrue);
        }
      });

      test('should handle edge case with minimum degree 2', () {
        final tree = BTree(minDegree: 2);
        final elements = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
        
        for (final element in elements) {
          tree.insert(element);
        }
        
        for (final element in elements) {
          expect(tree.contains(element), isTrue);
        }
      });
    });

    group('toString', () {
      test('should display tree structure', () {
        final tree = BTree(minDegree: 3);
        tree.insert(10);
        tree.insert(20);
        
        final str = tree.toString();
        expect(str, contains('Level 0'));
        expect(str, contains('[Leaf]'));
        expect(str, contains('[10, 20]'));
      });
    });
  });

  group('BTree with multiple types', () {
    test('should work with String keys', () {
      final tree = BTree(minDegree: 3);
      final elements = ['apple', 'banana', 'cherry', 'date'];
      
      for (final element in elements) {
        tree.insert(element);
      }
      
      for (final element in elements) {
        expect(tree.contains(element), isTrue);
      }
      
      expect(tree.contains('grape'), isFalse);
    });

    test('should work with double keys', () {
      final tree = BTree(minDegree: 3);
      final elements = [1.5, 2.7, 0.3, 10.1, 5.5];
      
      for (final element in elements) {
        tree.insert(element);
      }
      
      for (final element in elements) {
        expect(tree.contains(element), isTrue);
      }
    });
  });
}