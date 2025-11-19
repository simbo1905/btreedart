class BTreeNode {
  final int t;
  final bool isLeaf;
  final List<Comparable<dynamic>> keys = [];
  final List<BTreeNode> children = [];
  BTreeNode? next;

  BTreeNode({required this.t, required this.isLeaf});

  int get n => keys.length;

  bool get isFull => n == 2 * t - 1;

  static BTreeNode createLeaf(int t) {
    return BTreeNode(t: t, isLeaf: true);
  }

  static BTreeNode createInternal(int t) {
    return BTreeNode(t: t, isLeaf: false);
  }

  int findKeyIndex(Comparable<dynamic> key) {
    int idx = 0;
    while (idx < n && key.compareTo(keys[idx]) > 0) {
      idx++;
    }
    return idx;
  }

  bool hasKey(Comparable<dynamic> key) {
    final idx = findKeyIndex(key);
    return idx < n && keys[idx] == key;
  }

  void insertKeyNonFull(Comparable<dynamic> key) {
    if (isLeaf) {
      var i = n - 1;
      while (i >= 0 && key.compareTo(keys[i]) < 0) {
        if (i + 1 >= keys.length) {
          keys.add(keys[i]);
        } else {
          keys[i + 1] = keys[i];
        }
        i--;
      }
      if (i + 1 >= keys.length) {
        keys.add(key);
      } else {
        keys[i + 1] = key;
      }
    } else {
      var i = n - 1;
      while (i >= 0 && key.compareTo(keys[i]) < 0) {
        i--;
      }
      i++;
      
      final child = children[i];
      if (child.isFull) {
        splitChild(this, i, child);
        if (key.compareTo(keys[i]) > 0) {
          i++;
        }
      }
      children[i].insertKeyNonFull(key);
    }
  }

  static void splitChild(
    BTreeNode parent,
    int i,
    BTreeNode child,
  ) {
    final t = child.t;
    final newChild = createNode(t, child.isLeaf);
    
    for (int j = 0; j < t - 1; j++) {
      newChild.keys.add(child.keys[j + t]);
    }

    if (!child.isLeaf) {
      for (int j = 0; j < t; j++) {
        newChild.children.add(child.children[j + t]);
      }
    }

    final keyToPromote = child.keys[t - 1];
    child.keys.removeRange(t - 1, child.keys.length);

    parent.children.insert(i + 1, newChild);
    
    parent.keys.insert(i, keyToPromote);

    if (child.isLeaf) {
      newChild.next = child.next;
      child.next = newChild;
    }
  }

  static BTreeNode createNode(int t, bool isLeaf) {
    return BTreeNode(t: t, isLeaf: isLeaf);
  }

  void removeFromLeaf(int idx) {
    keys.removeAt(idx);
  }

  int getPredecessor(int idx) {
    var curr = children[idx];
    while (!curr.isLeaf) {
      curr = curr.children[curr.n];
    }
    return curr.n - 1;
  }

  int getSuccessor(int idx) {
    var curr = children[idx + 1];
    while (!curr.isLeaf) {
      curr = curr.children[0];
    }
    return 0;
  }

  BTreeNode getChild(int idx) => children[idx];

  bool hasChildren() => children.isNotEmpty;

  bool childAtHasMinKeys(int idx) {
    return children[idx].n < t;
  }

  BTreeNode childAt(int idx) => children[idx];

  void removeChild(int idx) {
    children.removeAt(idx);
  }

  void insertChild(int idx, BTreeNode child) {
    children.insert(idx, child);
  }

  bool childHasMinKeys(int idx) {
    return children[idx].n == t - 1;
  }

  Comparable<dynamic> removeKey(int idx) => keys.removeAt(idx);

  void insertKey(int idx, Comparable<dynamic> key) {
    keys.insert(idx, key);
  }

  Comparable<dynamic> getKey(int idx) => keys[idx];

  void setKey(int idx, Comparable<dynamic> key) {
    keys[idx] = key;
  }

  void addKey(Comparable<dynamic> key) {
    keys.add(key);
  }
}