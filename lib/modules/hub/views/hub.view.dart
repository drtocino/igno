import 'package:flutter/material.dart';
import 'package:igno/core/models/player.dart';
import 'package:igno/modules/hub/views/game_card.widget.dart';
import 'package:igno/modules/impostor/players_register.view.dart';
import 'package:igno/modules/impostor/role_reveal.view.dart';
import 'package:igno/styles/colors.dart';

class HubView extends StatefulWidget {
  const HubView({super.key});

  @override
  State<HubView> createState() => HubViewState();

}

class HubViewState extends State<HubView> {
  List<String> games = ['Impostor', 'Chess'];

  @override
  Widget build(BuildContext context) {
    const spacing = 8.0;
    const minItemWidth = 160.0;
    // List<Player> players = [
    //   Player(name: 'Alice'),
    //   Player(name: 'Bob'),
    //   Player(name: 'Charlie'),
    //   Player(name: 'Diana'),
    // ];

    return Material(
      color: MyColors.backgroundDark,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Igno', style: Theme.of(context).textTheme.titleLarge),
              LayoutBuilder(
                builder: (context, constraints) {
                  final maxWidth = constraints.maxWidth;
                  // determine how many columns fit (at least 1)
                  final rawColumns = ((maxWidth + spacing) / (minItemWidth + spacing)).floor();
                  final columns = rawColumns > 0 ? rawColumns : 1;
                  // compute exact width per item so items fill the whole row
                  final itemWidth = (maxWidth - spacing * (columns - 1)) / columns;
                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    alignment: WrapAlignment.start,
                    children: [
                      SizedBox(
                        width: itemWidth,
                        child: GameCardWidget(
                          title: 'Impostor',
                          subtitle: 'Play impostor now!',
                          onTap: () {
                            Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (_) => PlayersRegisterView()
                                )
                            );
                          },
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: Container(
                          decoration: BoxDecoration(
                            color: MyColors.inputBackgroundDark,

                          ),
                          child: GameCardWidget(
                            title: 'Ruleta',
                            subtitle: 'Juega a la ruleta biblica!',
                            imagePath: 'lib/assets/images/roulette.png',
                            onTap: () {
                              showDialog(context: context, builder: (_) => AlertDialog(
                                  title: Text('Coming Soon'),
                                  content: Text('This game is coming soon!'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.of(context).pop(),
                                      child: Text('OK'),
                                    ),
                                  ],
                                )
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  );
                },
              )

            ],
          )
          // Column(
          //   children: [
          //     Text('Igno'),
          //     ElevatedButton(onPressed: () => {}, child: Text('afasdf')),
              // Flexible(
              //   child: GridView.builder(
              //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              //       crossAxisCount: 2,
              //       childAspectRatio: 2,
              //       crossAxisSpacing: 8,
              //       mainAxisSpacing: 8,
              //       // mainAxisExtent: 200
              //     ),
              //     itemCount: games.length,
              //     itemBuilder: (context, index) => GameCardWidget(title: games[index], subtitle: games[index]),
              //     // children: [
              //     //   GameCardWidget(gameName: 'Impostor', description: 'Classic game')
              //     // ],
              //   ),
              // )
          //   ],
          // ),
        )
      ),
    );
  }

}

class ImposterPlayer extends Player {
  final bool isImpostor;

  ImposterPlayer({required super.name, required super.id, required this.isImpostor});
}