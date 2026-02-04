import 'dart:math';
import 'package:flutter/material.dart';
import 'package:igno/core/models/player.dart';
import 'package:igno/modules/hub/views/hub.view.dart';
import '../../core/widgets/coverable.widget.dart';

class RoleRevealView extends StatefulWidget {
  final List<Player> players;
  final double revealHeight;

  const RoleRevealView({
    super.key,
    required this.players,
    this.revealHeight = 220.0,
  });

  @override
  RoleRevealViewState createState() => RoleRevealViewState();
}

class RoleRevealViewState extends State<RoleRevealView> {
  late final int _impostorIndex;
  int _current = 0;

  @override
  void initState() {
    super.initState();
    final rnd = Random();
    _impostorIndex = rnd.nextInt(widget.players.length);
  }

  void _nextPlayer() {
    setState(() {
      _current++;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_current >= widget.players.length) {
      // All players have viewed their role
      return Scaffold(
        appBar: AppBar(title: const Text('Roles assigned')),
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_circle_outline, size: 64, color: Colors.green),
                const SizedBox(height: 12),
                const Text('Todos los jugadores han visto su rol.', style: TextStyle(fontSize: 18)),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Terminar / Iniciar'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final playerName = widget.players[_current].name;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Role Reveal'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Header: which player should hold the device
            Text('Turno de', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 6),
            Text(playerName, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),

            // Coverable area
            SizedBox(
              height: widget.revealHeight,
              child: Coverable(
                revealHeight: widget.revealHeight - 40,
                child: _buildRoleCard(context, isVisible: true, isImpostor: _current == _impostorIndex),
                cover: _buildCover(context),
              ),
            ),

            const SizedBox(height: 20),

            // Confirmation & Next
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _nextPlayer,

                child: const Text('Siguiente'),
              ),
            )
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildCover(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).colorScheme.primary,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.swipe_up, color: Colors.white, size: 32),
            SizedBox(height: 8),
            Text('Desliza hacia arriba', style: TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleCard(BuildContext context, {required bool isVisible, required bool isImpostor}) {
    final color = isImpostor ? Colors.redAccent : Colors.blueGrey;
    final label = isImpostor ? 'IMPOSTOR' : 'CREW';
    return Container(
      // margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 8),
            Text(
              isImpostor ? 'Eres el IMPOSTOR.\nMantenlo en secreto.' : 'Eres un CIVIL.\nEncuentra al impostor.',
              textAlign: TextAlign.center,
              style: TextStyle(color: color.withOpacity(0.8)),
            ),
          ],
        ),
      ),
    );
  }
}