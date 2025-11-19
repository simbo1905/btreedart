import 'package:btree/btree.dart';

void main() {
  final btree = BTree(minDegree: 3);

  print('Creating B-tree with minimum degree: 3\n');

  // Insert elements into the B-tree
  final elements = [2, 4, 7, 10, 17, 21, 28];
  print('Inserting elements: $elements');
  
  for (final element in elements) {
    print('- Inserting $element');
    btree.insert(element);
  }

  // Print the B-tree
  print('\nB-tree after insertion:');
  print(btree.toString());

  // Search for a key
  final keyToSearch = 17;
  final found = btree.contains(keyToSearch);

  print('\nSearching for key $keyToSearch:');
  if (found) {
    print('Key $keyToSearch found in the B-tree.');
  } else {
    print('Key $keyToSearch not found in the B-tree.');
  }

  // Delete element from the B-tree
  print('\nDeleting key $keyToSearch from the B-tree...');
  btree.remove(keyToSearch);

  // Print the B-tree after deletion
  print('\nB-tree after deletion:');
  print(btree.toString());

  final foundAfterDeletion = btree.contains(keyToSearch);
  print('\nSearching for key $keyToSearch after deletion:');
  if (foundAfterDeletion) {
    print('Key $keyToSearch found in the B-tree.');
  } else {
    print('Key $keyToSearch not found in the B-tree.');
  }

  // Additional operations
  print('\n\nAdditional operations:');
  print('- Contains 10: ${btree.contains(10)}');
  print('- Contains 17: ${btree.contains(17)}');
  print('- Contains 99: ${btree.contains(99)}');

  // Insert more elements to test growth
  print('\n\nInserting more elements to test growth:');
  final moreElements = [1, 3, 5, 6, 8, 9, 11, 12, 13, 14, 15, 16, 18, 19, 20];
  for (final element in moreElements) {
    print('- Inserting $element');
    btree.insert(element);
  }

  print('\nB-tree after inserting ${moreElements.length} more elements:');
  print(btree.toString());

  // Test removal from a larger tree
  print('\nRemoving some elements:');
  final removals = [5, 10, 15];
  for (final removal in removals) {
    print('- Removing $removal');
    btree.remove(removal);
  }

  print('\nB-tree after removals:');
  print(btree.toString());

  // Test traversal
  print('\nIn-order traversal of keys (ascending):');
  _inOrderTraversal(btree.rootNode);
  print('\n');
}

void _inOrderTraversal<Comparable>(BTreeNode node) {
  for (int i = 0; i < node.keys.length; i++) {
    if (!node.isLeaf) {
      _inOrderTraversal(node.children[i]);
    }
    print('${node.keys[i]} ');
    if (i == node.keys.length - 1 && !node.isLeaf) {
      _inOrderTraversal(node.children[i + 1]);
    }
  }
}