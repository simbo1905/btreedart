import 'src/btree_base.dart';
import 'src/btree_node.dart';

export 'src/btree_base.dart';
export 'src/btree_node.dart';

class BTree extends BTreeBase {
  BTree({int minDegree = 3}) : super(minDegree);

  factory BTree.fromIterable(Iterable<Comparable<dynamic>> elements, {int minDegree = 3}) {
    final tree = BTree(minDegree: minDegree);
    for (final element in elements) {
      tree.insert(element);
    }
    return tree;
  }

  void insert(Comparable<dynamic> key) => insertKey(key);

  bool contains(Comparable<dynamic> key) => search(key);

  void remove(Comparable<dynamic> key) => deleteKey(key);

  BTreeNode get rootNode => root;

  @override
  String toString() => display();
}