import 'package:flutter/material.dart';
import '../models/task.dart';

class MovieRankingList extends StatefulWidget {
  const MovieRankingList({super.key});

  @override
  State<MovieRankingList> createState() => _MovieRankingListState();
}

class _MovieRankingListState extends State<MovieRankingList> {
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'The Shawshank Redemption',
      description: 'Drama • 1994 • IMDb 9.3',
      imageUrl: 'https://m.media-amazon.com/images/I/51NiGlapXlL._AC_.jpg',
    ),
    Task(
      id: '2',
      title: 'The Dark Knight',
      description: 'Action • 2008 • IMDb 9.0',
      imageUrl:
          'https://m.media-amazon.com/images/M/MV5BMTMxNTMwODM0NF5BMl5BanBnXkFtZTcwODAyMTk2Mw@@._V1_.jpg',
    ),
    Task(
      id: '3',
      title: 'Inception',
      description: 'Sci-Fi • 2010 • IMDb 8.8',
      imageUrl:
          'https://m.media-amazon.com/images/M/MV5BMjAxMzY3NjcxNF5BMl5BanBnXkFtZTcwNTI5OTM0Mw@@._V1_.jpg',
    ),
  ];

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final task = _tasks.removeAt(oldIndex);
      _tasks.insert(newIndex, task);
    });
  }

  void _onDismissed(int index) {
    final task = _tasks[index];
    setState(() {
      _tasks.removeAt(index);
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('ลบ "${task.title}" ออกจากอันดับ')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movie Ranking')),
      body: ReorderableListView.builder(
        padding: const EdgeInsets.all(16),
        buildDefaultDragHandles: false,
        itemCount: _tasks.length,
        onReorder: _onReorder,
        itemBuilder: (context, index) {
          final task = _tasks[index];

          return Dismissible(
            key: ValueKey(task.id),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) => _onDismissed(index),
            child: Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  // Poster + Drag handle
                  ReorderableDragStartListener(
                    index: index,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          task.imageUrl!,
                          width: 60,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  Expanded(
                    child: ListTile(
                      title: Text(
                        '${index + 1}. ${task.title}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(task.description),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _onDismissed(index),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
