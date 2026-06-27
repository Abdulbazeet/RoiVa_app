import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ReminderNotification extends StatefulWidget {
  bool isOn;
  final String assets;
  final String title;
  final String description;
  bool hasChild;
  Widget child;

  ReminderNotification({
    super.key,
    required this.isOn,
    required this.assets,
    required this.title,
    required this.description,
    this.hasChild = false,
    this.child = const SizedBox.shrink(),
  });

  @override
  State<ReminderNotification> createState() => _ReminderNotificationState();
}

class _ReminderNotificationState extends State<ReminderNotification>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late bool _isOn;

  @override
  void initState() {
    super.initState();
    _isOn = widget.isOn;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
      value: _isOn ? 1.0 : 0.0,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Handle animation when switch state changes
    if (_isOn != widget.isOn) {
      _isOn = widget.isOn;
      if (_isOn) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: .15),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    widget.assets,
                    height: 20,
                    width: 20,

                    colorFilter: ColorFilter.mode(
                      Theme.of(context).colorScheme.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      widget.title,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(fontWeight: .bold),
                    ),
                    Text(
                      widget.description,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10),
              Switch(
                value: widget.isOn,
                onChanged: (val) {
                  setState(() {
                    widget.isOn = val;
                  });
                },

                activeThumbColor: Theme.of(context).colorScheme.onSurface,
              ),
            ],
          ),

          if (widget.hasChild) ...[
            SizeTransition(
              sizeFactor: _animationController,
              axis: Axis.vertical,
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Divider(),
                  SizedBox(height: 20),
                  widget.child,
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
