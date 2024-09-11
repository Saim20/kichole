import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/data/categories.dart';
import 'package:kichole/helpers/date_time_helpers.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:kichole/services/passer_provider.dart';
import 'package:kichole/widgets/event_card.dart';
import 'package:provider/provider.dart';

class AllEventsView extends StatefulWidget {
  const AllEventsView({super.key});

  static const String routeName = '/all_events';

  @override
  State<AllEventsView> createState() => _AllEventsViewState();
}

class _AllEventsViewState extends State<AllEventsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Events'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<DataProvider>().fetchEvents();
            },
          ),
          // * Filter button
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // * Show filter dialog
              showDialog(
                  context: context,
                  builder: (context) {
                    return const AllEventsFilter();
                  });
            },
          ),
        ],
      ),
      body: ListView(
        children: context.watch<DataProvider>().events!.values.map((event) {
          if (context.watch<FilterPasserProvider>().selectedStartDate != null &&
              event.startDate.isBefore(
                  context.watch<FilterPasserProvider>().selectedStartDate!)) {
            return const SizedBox();
          }
          if (context.watch<FilterPasserProvider>().selectedEndDate != null &&
              event.endDate.isAfter(
                  context.watch<FilterPasserProvider>().selectedEndDate!)) {
            return const SizedBox();
          }
          if (context
                  .watch<FilterPasserProvider>()
                  .selectedCategories
                  .isNotEmpty &&
              !context
                  .watch<FilterPasserProvider>()
                  .selectedCategories
                  .contains(event.category)) {
            return const SizedBox();
          }
          return SizedBox(
            height: 200,
            child: EventCard(
              event: event,
              details: true,
            ),
          );
        }).toList(),
      ),
    );
  }
}

class AllEventsFilter extends StatelessWidget {
  const AllEventsFilter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Filter Events'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // * Start date
            ListTile(
              title: const Text('Start Date'),
              trailing: Text(context
                          .watch<FilterPasserProvider>()
                          .selectedStartDate !=
                      null
                  ? dateTimeToDDMMMMYYYY(
                      context.watch<FilterPasserProvider>().selectedStartDate!)
                  : 'Select'),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (date != null) {
                  context.read<FilterPasserProvider>().setStartDate(date);
                }
              },
            ),
            // * End date
            ListTile(
              title: const Text('End Date'),
              trailing: Text(context
                          .watch<FilterPasserProvider>()
                          .selectedEndDate !=
                      null
                  ? dateTimeToDDMMMMYYYY(
                      context.watch<FilterPasserProvider>().selectedEndDate!)
                  : 'Select'),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (date != null) {
                  context.read<FilterPasserProvider>().setEndDate(date);
                }
              },
            ),
            Column(
              children: [
                const Text('Categories'),
                const SizedBox(height: 5),
                Wrap(
                  children: categories.map((category) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: FilterChip(
                        label: Text(category),
                        selected: context
                            .watch<FilterPasserProvider>()
                            .selectedCategories
                            .contains(category),
                        onSelected: (selected) {
                          if (selected) {
                            context
                                .read<FilterPasserProvider>()
                                .addCategory(category);
                          } else {
                            context
                                .read<FilterPasserProvider>()
                                .removeCategory(category);
                          }
                        },
                      ),
                    );
                  }).toList(),
                ),
              ],
            )
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            context.read<FilterPasserProvider>().clearFilters();
            context.pop();
          },
          child: const Text('Clear Filters'),
        ),
        TextButton(
          onPressed: () {
            context.pop();
          },
          child: const Text('Filter'),
        ),
      ],
    );
  }
}
