import 'package:material_ui/material_ui.dart';
import 'package:flutter_fight_club/fight_result.dart';
import 'package:flutter_fight_club/pages/fight_page.dart';
import 'package:flutter_fight_club/pages/statistics_page.dart';
import 'package:flutter_fight_club/resources/fight_club_colors.dart';
import 'package:flutter_fight_club/widgets/action_button.dart';
import 'package:flutter_fight_club/widgets/fight_result_widget.dart';
import 'package:flutter_fight_club/widgets/secondary_action_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late Future<String?> _lastResult = _readLastResult();

  Future<String?> _readLastResult() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("last_fight_result");
  }

  Future<void> _startFight() async {
    await Navigator.of(
      context,
    ).push<void>(MaterialPageRoute(builder: (_) => const FightPage()));
    if (mounted) {
      setState(() {
        _lastResult = _readLastResult();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FightClubColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            Center(
              child: Text(
                "The\nFight\nClub".toUpperCase(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  color: FightClubColors.darkGreyText,
                ),
              ),
            ),
            Expanded(child: SizedBox()),
            FutureBuilder<String?>(
              future: _lastResult,
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data == null) {
                  return const SizedBox();
                }
                final FightResult fightResult = FightResult.getByName(
                  snapshot.data!,
                );
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Last fight result",
                      style: TextStyle(
                        color: FightClubColors.darkGreyText,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),
                    FightResultWidget(fightResult: fightResult),
                  ],
                );
              },
            ),
            Expanded(child: SizedBox()),
            SecondaryActionButton(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => StatisticsPage()),
                );
              },
              text: "Statistics",
            ),
            const SizedBox(height: 12),
            ActionButton(
              onTap: _startFight,
              color: FightClubColors.blackButton,
              text: "Start".toUpperCase(),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
