// dart
import 'package:flutter/material.dart';
import 'dart:math';

import '../../core/models/player.dart';

class PlayersRegisterView extends StatefulWidget {
  const PlayersRegisterView({Key? key}) : super(key: key);

  @override
  _PlayersRegisterViewState createState() => _PlayersRegisterViewState();
}

class _PlayersRegisterViewState extends State<PlayersRegisterView> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final List<Player> _players = [];

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  String _generateId() => DateTime.now().millisecondsSinceEpoch.toString() +
      Random().nextInt(1000).toString();

  void _addPlayer() {
    final name = _controller.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a player name before adding.')),
      );
      return;
    }
    setState(() {
      _players.add(Player(id: _generateId(), name: name));
      _controller.clear();
      _focusNode.requestFocus();
    });
  }

  void _removePlayer(int index) {
    setState(() {
      _players.removeAt(index);
    });
  }

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (oldIndex < newIndex) newIndex -= 1;
      final item = _players.removeAt(oldIndex);
      _players.insert(newIndex, item);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register Players'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Input + Add button
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    decoration: const InputDecoration(
                      labelText: 'Player name',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addPlayer(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: _addPlayer,
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Info when empty
            if (_players.isEmpty)
              Expanded(
                child: Center(
                  child: Text(
                    'No players yet.\nAdd players using the input above.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              )
            else
              // Reorderable list
              Expanded(
                child: Card(
                  elevation: 2,
                  child: ReorderableListView(
                    onReorder: _onReorder,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    children: [
                      for (int i = 0; i < _players.length; i++)
                        ListTile(
                          key: ValueKey(_players[i].id),
                          leading: const Icon(Icons.drag_handle),
                          title: Text(_players[i].name),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () => _removePlayer(i),
                                tooltip: 'Remove player',
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 8),
            // Example action area (e.g., proceed)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _players.isNotEmpty
                        ? () {
                            // Example: proceed with registered players
                            // Replace with navigation or your logic.
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    'Registered ${_players.length} players.'),
                              ),
                            );
                          }
                        : null,
                    child: const Text('Proceed'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}