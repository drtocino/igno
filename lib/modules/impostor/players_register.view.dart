// dart
import 'package:flutter/material.dart';
import 'package:igno/modules/impostor/role_reveal.view.dart';
import 'package:igno/styles/colors.dart';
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
                      // decoration: const InputDecoration(
                      //   labelText: 'Nombre de jugador',
                      //   border: OutlineInputBorder(),
                      // ),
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
              // Info when empty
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
                      color: MyColors.inputBackgroundDark,
                    ),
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
                                    tooltip: 'Quitar jugador',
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