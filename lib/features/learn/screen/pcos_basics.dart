import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/model/basic_models.dart';

class PcosBasics extends StatefulWidget {
  const PcosBasics({super.key});

  @override
  State<PcosBasics> createState() => _PcosBasicsState();
}

class _PcosBasicsState extends State<PcosBasics> {
  List<PcosTopic> pcosBasics = Utils.pcosBasicsTopics
      .map((e) => PcosTopic.fromMap(e))
      .toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'PCOS Basic',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'Start here to understand PCOS better',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: .75),
                ),
              ),
              SizedBox(height: 20),

              ListView.builder(
                itemCount: pcosBasics.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  navigateToScreen() {
                    switch (index) {
                      case 0:
                        context.push('/what-is-pcos');

                        break;
                      case 1:
                        context.push('/common-symptoms');

                        break;
                      case 2:
                        context.push('/what-causes-pcos');

                        break;
                      case 3:
                        context.push('/manage-pcos');

                        break;
                        

                      default:
                    }
                  }

                  return GestureDetector(
                    onTap: () {
                      navigateToScreen();
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).colorScheme.surface.withValues(blue: .25),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ListTile(
                        title: Text(
                          pcosBasics[index].title,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontWeight: .bold, fontSize: 12),
                        ),
                        subtitle: Text(
                          pcosBasics[index].subtitle,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontWeight: .w400, fontSize: 12),
                        ),
                        leading: CircleAvatar(
                          backgroundColor: pcosBasics[index].containerColor,
                          child: Icon(
                            pcosBasics[index].icon,
                            color: pcosBasics[index].iconColor,
                          ),
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.arrow_forward_ios),
                          onPressed: () {
                            // Handle trailing icon press
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
