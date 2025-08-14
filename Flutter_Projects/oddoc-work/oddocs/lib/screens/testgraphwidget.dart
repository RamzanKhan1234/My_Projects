import 'package:flutter/material.dart';
import 'package:graphview/GraphView.dart';
import 'package:oddoc/models/doctorlistmodel.dart';

class GraphTreeDemo extends StatefulWidget {
  const GraphTreeDemo({super.key});

  @override
  State<GraphTreeDemo> createState() => _GraphTreeDemoState();
}

class _GraphTreeDemoState extends State<GraphTreeDemo> {
  final Graph graph = Graph()..isTree = true; // Set as a tree
  BuchheimWalkerConfiguration builder = BuchheimWalkerConfiguration();

  @override
  void initState() {
    super.initState();

    // Define nodes and edges
    final node1 = Node.Id(1);
    final node2 = Node.Id(2);
    final node3 = Node.Id(3);
    final node4 = Node.Id(4);
    final node5 = Node.Id(5);
    final node6 = Node.Id(6);
    final node7 = Node.Id(7);
    // final node8 = Node.Id(8);
    // final node9 = Node.Id(9);
    graph.addEdge(node1, node2);
    graph.addEdge(node1, node3);
    graph.addEdge(node1, node4);
    graph.addEdge(node2, node5);
    graph.addEdge(node4, node6);
    graph.addEdge(node4, node7);
    // graph.addEdge(node6, node8);
    // graph.addEdge(node4, node7);
    // graph.addEdge(node4, node8);
    // graph.addEdge(node3, node8);
    // graph.addEdge(node3, node5);
    // graph.addEdge(node2, node6);
    // graph.addEdge(node4, node7);
    // graph.addEdge(node4, node8);
    // graph.addEdge(node4, node9);

    // Set layout builder configuration
    builder
      ..siblingSeparation = 100
      ..levelSeparation = 100
      ..subtreeSeparation = 100
      ..orientation = BuchheimWalkerConfiguration.ORIENTATION_TOP_BOTTOM;
  }

  final List<String> fruits = [
    "Aysha",
    "Emman",
    "Adeel",
    "Ijaz",
    "Ehasan",
    "Iqra",
    "Mahnoor"
  ];

  DoctorListModel? doctorListModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('My Team'),
      ),
      body: InteractiveViewer(
        constrained: false,
        boundaryMargin: const EdgeInsets.all(100),
        minScale: 0.01,
        maxScale: 5.6,
        child: GraphView(
          graph: graph,
          algorithm:
              BuchheimWalkerAlgorithm(builder, TreeEdgeRenderer(builder)),
          paint: Paint()
            ..color = Colors.green
            ..strokeWidth = 1
            ..style = PaintingStyle.stroke,
          builder: (Node node) {
            // Customize node widget based on ID
            var doctorsindex = node.key!.value % fruits.length;
            var doctorsname = fruits[doctorsindex];
            return Container(
              height: 100,
              width: 100,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                boxShadow: const [
                  BoxShadow(color: Colors.blue, spreadRadius: 1)
                ],
              ),
              child: Text('Dr $doctorsname'),
            );
          },
        ),
      ),
    );
  }
}
