import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:numberpicker/numberpicker.dart';
import 'package:provider/provider.dart';
import 'package:clock_app/Pages/watchCard.dart';
import 'package:clock_app/Pages/stopwatch_data.dart';
import 'package:clock_app/Pages/timer_data.dart';
import 'package:clock_app/Themes/theme_provider.dart';

class WatchList extends StatefulWidget {
  const WatchList({super.key});

  @override
  State<WatchList> createState() => _WatchListState();
}

class _WatchListState extends State<WatchList> {
  late Box<StopwatchData> stopwatchBox;
  late Box<TimerData> timerBox;

  @override
  void initState() {
    super.initState();
    stopwatchBox = Hive.box<StopwatchData>('stopwatches');
    timerBox = Hive.box<TimerData>('timers');
  }

  List<dynamic> get _items {
    return [...stopwatchBox.values, ...timerBox.values];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Just A Clock App',
          style: TextStyle(
            color: Theme.of(context).colorScheme.inversePrimary,
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              _addStopwatchOrTimer();
            },
          ),
        ],
      ),
      drawer: Drawer(
        width: MediaQuery.of(context).size.width * 2 / 3,
        backgroundColor: Theme.of(context).colorScheme.surface,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).size.height / 12,
                bottom: MediaQuery.of(context).size.height / 30,
                left: MediaQuery.of(context).size.height / 45,
                right: MediaQuery.of(context).size.height / 20,
              ),
              child: Column(
                children: [
                  SizedBox(
                    child: Image.asset("assets/1.png"),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    child: Image.asset("assets/text.png"),
                  ),
                ],
              ),
            ),
            ListTile(
              splashColor: Colors.transparent,
              hoverColor: Colors.transparent,
              selectedTileColor: Colors.transparent,
              trailing: Switch(
                value: Provider.of<ThemeProvider>(context).isDarkMode,
                onChanged: (value) =>
                    Provider.of<ThemeProvider>(context, listen: false)
                        .toggleTheme(),
              ),
              leading: Icon(
                Provider.of<ThemeProvider>(context).isDarkMode
                    ? Icons.dark_mode
                    : Icons.light_mode,
                color: Colors.grey,
              ),
              title: Text(
                Provider.of<ThemeProvider>(context).isDarkMode
                    ? "Dark Mode"
                    : "Light Mode",
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width / 25,
                ),
              ),
              onTap: () => Provider.of<ThemeProvider>(context, listen: false)
                  .toggleTheme(),
            ),
          ],
        ),
      ),
      body: _items.isEmpty
          ? SafeArea(
              child: Center(
                child: Text(
                  "No stopwatch or timer added",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                ),
              ),
            )
          : SafeArea(
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  var item = _items[index];
                  return WatchCard(
                    data: item,
                    onStateChanged: () {
                      setState(() {});
                    },
                    onDelete: () {
                      setState(() {
                        if (item is StopwatchData) {
                          stopwatchBox.delete(item.key);
                        } else if (item is TimerData) {
                          timerBox.delete(item.key);
                        }
                      });
                    },
                  );
                },
              ),
            ),
    );
  }

  void _addStopwatchOrTimer() {
    showDialog(
      context: context,
      builder: (context) {
        return SafeArea(
          child: AlertDialog(
            title: Text(
              'Choose an option',
              style: TextStyle(
                color: Theme.of(context).colorScheme.inversePrimary,
                fontWeight: FontWeight.w500,
                fontSize: 22,
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.timer),
                  title: Text(
                    'Add Timer',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary,
                      fontWeight: FontWeight.w500,
                      fontSize: 17,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    _addTimer(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.av_timer),
                  title: Text(
                    'Add Stopwatch',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary,
                      fontWeight: FontWeight.w500,
                      fontSize: 17,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    _addStopwatch(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _addStopwatch(BuildContext context) {
    TextEditingController nameController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled:
          true, // Allow full screen adjustment when keyboard appears
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context)
                  .viewInsets
                  .bottom, // Adjust for keyboard
              left: 16,
              right: 16,
              top: 16,
            ),
            child: SingleChildScrollView(
              // Make the content scrollable
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Name Your Stopwatch',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      hintText: 'Enter name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          stopwatchBox
                              .add(StopwatchData(name: nameController.text));
                        });
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            Theme.of(context).colorScheme.background,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Add Stopwatch',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.inversePrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _addTimer(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    int selectedHours = 0;
    int selectedMinutes = 0;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Allow the bottom sheet to expand
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context)
                  .viewInsets
                  .bottom, // Adjust for keyboard
              left: 16,
              right: 16,
              top: 16,
            ),
            child: StatefulBuilder(
              builder: (BuildContext context, StateSetter setModalState) {
                return SafeArea(
                  child: SingleChildScrollView(
                    // Make the content scrollable
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.width / 60,
                        ),
                        Text('Set Timer',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        SizedBox(
                          height: MediaQuery.of(context).size.width / 20,
                        ),
                        TextField(
                          controller: nameController,
                          decoration: const InputDecoration(
                            hintText: 'Enter Timer Name',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                Text(
                                  'Hours',
                                  style: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .inversePrimary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                                NumberPicker(
                                  selectedTextStyle: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .inversePrimary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                  textStyle: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.secondary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                  minValue: 0,
                                  maxValue: 23,
                                  value: selectedHours,
                                  onChanged: (value) {
                                    setModalState(() => selectedHours = value);
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(width: 20),
                            Column(
                              children: [
                                Text(
                                  'Minutes',
                                  style: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .inversePrimary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                ),
                                NumberPicker(
                                  selectedTextStyle: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .inversePrimary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                  textStyle: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.secondary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                                  minValue: 0,
                                  maxValue: 59,
                                  value: selectedMinutes,
                                  onChanged: (value) {
                                    setModalState(
                                        () => selectedMinutes = value);
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              int durationInSeconds = (selectedHours * 3600) +
                                  (selectedMinutes * 60);
                              setState(() {
                                Hive.box<TimerData>('timers').add(TimerData(
                                  name: nameController.text,
                                  durationInSeconds: durationInSeconds,
                                ));
                              });
                              Navigator.of(context).pop();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  Theme.of(context).colorScheme.background,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'Add Timer',
                              style: TextStyle(
                                color: Theme.of(context)
                                    .colorScheme
                                    .inversePrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
