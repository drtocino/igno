// dart
import 'package:flutter/material.dart';
import 'package:igno/modules/impostor/role_reveal.view.dart';
import 'package:igno/styles/colors.dart';
import 'dart:math';

import '../../core/models/player.dart';

class PlayersRegisterView extends StatefulWidget {
  const PlayersRegisterView({super.key});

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
        const SnackBar(content: Text('Ingresa un nombre de jugador antes de agregar.')),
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
        title: const Text('Registrar jugadores'),
      ),
      body: SafeArea(
        child: Padding(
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
                      onSubmitted: (_) => _addPlayer(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: _addPlayer,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (_players.isEmpty)
                Expanded(
                  child: Center(
                    child: Text(
                      'Sin jugadores.\nAgrega jugadores en el registro de arriba.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                )
              else
                // Reorderable list
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Theme.of(context).colorScheme.surface,
                    ),
                    child: ReorderableListView(
                        onReorder: _onReorder,
                        clipBehavior: Clip.antiAlias,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        children: [
                          for (int i = 0; i < _players.length; i++)
                          Container(
                            key: ValueKey(_players[i].id),
                            // margin: const EdgeInsets.all(8.0), // Adds space so borders are visible
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              color: Colors.white, // Background of the tile
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Theme.of(context).colorScheme.onSurface, width: 2), // The persistent border
                            ),
                            child: ListTile(
                              leading: const Icon(Icons.drag_handle),
                              title: Text(_players[i].name, style: TextStyle(backgroundColor: Colors.transparent),),
                              tileColor: Colors.transparent,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: Theme.of(context).colorScheme.onSurface, width: 2)),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () => _removePlayer(i),
                                tooltip: 'Quitar jugador',
                              ),
                            ),
                          )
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
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => RoleRevealView(players: _players),
                                ),
                              );
                            }
                          : null,
                      child: const Text('Proceder'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}