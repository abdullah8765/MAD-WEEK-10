import 'package:flutter/material.dart';

void main() => runApp(const ScrollingWidgetsDemo());

class ScrollingWidgetsDemo extends StatelessWidget {
  const ScrollingWidgetsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scrolling Widgets Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DemoHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DemoHome extends StatelessWidget {
  const DemoHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Layout & Scroll Demo')),
      body: CustomScrollView(
        slivers: [
          // 🔹 1. CustomScrollView + SliverAppBar
          SliverAppBar(
            floating: true,
            pinned: true,
            expandedHeight: 150,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Custom Scrolling Effects'),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue, Colors.lightBlueAccent],
                  ),
                ),
              ),
            ),
          ),

          // 🔹 2. ListView-style section (SliverList)
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) => Card(
                margin: const EdgeInsets.all(10),
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  leading: CircleAvatar(child: Text("${index + 1}")),
                  title: Text("List Item ${index + 1}"),
                  subtitle: const Text("Card with rounded corners & shadow"),
                ),
              ),
              childCount: 5,
            ),
          ),

          // 🔹 3. GridView-style section (SliverGrid)
          SliverPadding(
            padding: const EdgeInsets.all(10),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) => Card(
                  color: Colors.blueAccent.shade100,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      "Grid Item ${index + 1}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                childCount: 6,
              ),
            ),
          ),

          // 🔹 4. Stack example (overlapping widgets)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  const Positioned(
                    top: 30,
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.person, color: Colors.white, size: 40),
                    ),
                  ),
                  const Positioned(
                    bottom: 20,
                    child: Text(
                      "Stack Example (Overlapping Widgets)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
