import 'btree_node.dart';

abstract class BTreeBase {
  final int t;
  late BTreeNode root;

  BTreeBase(this.t) {
    root = BTreeNode.createLeaf(t);
  }

  void insertKey(Comparable<dynamic> key) {
    if (root.isFull) {
      final newRoot = BTreeNode.createInternal(t);
      newRoot.children.add(root);
      BTreeNode.splitChild(newRoot, 0, root);
      newRoot.insertKeyNonFull(key);
      root = newRoot;
    } else {
      root.insertKeyNonFull(key);
    }
  }

  bool search(Comparable<dynamic> key) {
    return _searchNode(root, key);
  }

  bool _searchNode(BTreeNode node, Comparable<dynamic> key) {
    int i = 0;
    while (i < node.n && key.compareTo(node.keys[i]) > 0) {
      i++;
    }
    
    if (i < node.n && key == node.keys[i]) {
      return true;
    }
    
    if (node.isLeaf) {
      return false;
    }
    
    return _searchNode(node.children[i], key);
  }

  void deleteKey(Comparable<dynamic> key) {
    _deleteKeyHelper(root, key);
    
    if (root.n == 0 && !root.isLeaf) {
      root = root.children[0];
    }
  }

  void _deleteKeyHelper(BTreeNode node, Comparable<dynamic> key) {
    final idx = _findKeyIndex(node, key);
    
    if (idx < node.n && node.keys[idx] == key) {
      if (node.isLeaf) {
        node.removeFromLeaf(idx);
      } else {
        _deleteFromInternal(node, idx, key);
      }
    } else {
      if (node.isLeaf) {
        // Key not found
        return;
      }
      
      final isLastChild = (idx == node.n);
      
      if (node.children[idx].n < t) {
        _fill(node, idx);
      }
      
      if (isLastChild && idx > node.n) {
        _deleteKeyHelper(node.children[idx - 1], key);
      } else {
        _deleteKeyHelper(node.children[idx], key);
      }
    }
  }

  void _deleteFromInternal(BTreeNode node, int idx, Comparable<dynamic> key) {
    final predecessorIdx = _getPredecessor(node, idx);
    final childMinus = node.children[idx];
    final leftChild = node.children[idx - 1];
    
    if (leftChild.n >= t) {
      const predecessor = 0; // This will be updated
      final predKey = leftChild.keys[leftChild.n - 1];
      node.setKey(idx, predKey);
      _deleteKeyHelper(leftChild, predKey);
    } else if (childMinus.n >= t) {
      // Borrow from right sibling
      final rightChild = childMinus;
      final successorKey = rightChild.keys[0];
      node.setKey(idx, successorKey);
      _deleteKeyHelper(rightChild, successorKey);
    } else {
      // Merge children
      _merge(node, idx - 1);
      _deleteKeyHelper(node.children[idx - 1], node.getKey(idx - 1));
      node.setKey(idx - 1, node.getKey(idx));
      _deleteKeyHelper(node.children[idx], key);
    }
  }

  int _findKeyIndex(BTreeNode node, Comparable<dynamic> key) {
    int idx = 0;
    while (idx < node.n && key.compareTo(node.keys[idx]) > 0) {
      idx++;
    }
    return idx;
  }

  int _getPredecessor(BTreeNode node, int idx) {
    var curr = node.children[idx];
    while (!curr.isLeaf) {
      curr = curr.children[curr.n];
    }
    return curr.n - 1;
  }

  void _fill(BTreeNode node, int idx) {
    if (idx != 0 && node.children[idx - 1].n >= t) {
      _borrowFromPrev(node, idx);
    } else if (idx != node.n && node.children[idx + 1].n >= t) {
      _borrowFromNext(node, idx);
    } else {
      if (idx != node.n) {
        _merge(node, idx);
      } else {
        _merge(node, idx - 1);
      }
    }
  }

  void _borrowFromPrev(BTreeNode node, int idx) {
    final child = node.children[idx];
    final sibling = node.children[idx - 1];
    
    child.keys.insert(0, node.keys[idx - 1]);
    
    if (!child.isLeaf) {
      final siblingLastChild = sibling.children.removeLast();
      child.children.insert(0, siblingLastChild);
    }
    
    node.keys[idx - 1] = sibling.keys.removeLast();
  }

  void _borrowFromNext(BTreeNode node, int idx) {
    final child = node.children[idx];
    final sibling = node.children[idx + 1];
    
    child.keys.add(node.keys[idx]);
    
    if (!child.isLeaf) {
      child.children.add(sibling.children.removeAt(0));
    }
    
    node.keys[idx] = sibling.keys.removeAt(0);
  }

  void _merge(BTreeNode node, int idx) {
    final child = node.children[idx];
    final sibling = node.children[idx + 1];
    
    child.keys.add(node.keys.removeAt(idx));
    
    child.keys.addAll(sibling.keys);
    
    if (!child.isLeaf) {
      child.children.addAll(sibling.children);
    }
    
    if (child.isLeaf) {
      child.next = sibling.next;
    }
    
    node.children.removeAt(idx + 1);
  }

  String display() => _displayNode(root, 0);

  String _displayNode(BTreeNode node, int level) {
    final indent = '  ' * level;
    final buffer = StringBuffer('${indent}Level $level: ');
    
    if (node.isLeaf) {
      buffer.write('[Leaf] ');
    } else {
      buffer.write('[Internal] ');
    }
    
    buffer.write('Keys: ${node.keys}, ');
    buffer.write('n: ${node.n}, ');
    if (!node.isLeaf) {
      buffer.write('Children: ${node.children.length}');
    } else {
      buffer.write('Next: ${node.next != null ? 'has next' : 'null'}');
    }
    buffer.writeln();
    
    if (!node.isLeaf) {
      for (int i = 0; i < node.children.length; i++) {
        buffer.write(_displayNode(node.children[i], level + 1));
      }
    }
    
    return buffer.toString();
  }
}