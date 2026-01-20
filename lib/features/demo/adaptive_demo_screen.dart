import 'package:flutter/material.dart';
import '../../core/responsive/device_type.dart';
import '../../core/responsive/responsive_value.dart';

class AdaptiveDemoScreen extends StatelessWidget {
  const AdaptiveDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Responsive values for grid columns
    final gridColumns = ResponsiveValue<int>(
      mobile: 1,
      tabletPortrait: 2,
      tabletLandscape: 4,
    ).value(context);

    // Responsive values for padding
    final screenPadding = ResponsiveValue<double>(
      mobile: 16.0,
      tabletPortrait: 24.0,
      tabletLandscape: 32.0,
    ).value(context);

    // Responsive values for spacing
    final gridSpacing = ResponsiveValue<double>(
      mobile: 12.0,
      tabletPortrait: 16.0,
      tabletLandscape: 20.0,
    ).value(context);

    // Responsive values for title font size
    final titleFontSize = ResponsiveValue<double>(
      mobile: 24.0,
      tabletPortrait: 35.0,
      tabletLandscape: 40.0,
    ).value(context);

    // Responsive values for card title font size
    final cardTitleFontSize = ResponsiveValue<double>(
      mobile: 16.0,
      tabletPortrait: 18.0,
      tabletLandscape: 20.0,
    ).value(context);

    // Responsive values for card subtitle font size
    final cardSubtitleFontSize = ResponsiveValue<double>(
      mobile: 12.0,
      tabletPortrait: 14.0,
      tabletLandscape: 16.0,
    ).value(context);

    // Determine current layout type
    String layoutType;
    if (DeviceType.isTabletLandscape(context)) {
      layoutType = 'Tablet Landscape';
    } else if (DeviceType.isTabletPortrait(context)) {
      layoutType = 'Tablet Portrait';
    } else {
      layoutType = 'Mobile';
    }

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Adaptive UI Demo'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Layout indicator
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(screenPadding),
            color: Colors.blue.shade50,
            child: Text(
              'Current Layout: $layoutType',
              style: TextStyle(
                fontSize: titleFontSize,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          // Grid view
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(screenPadding),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: gridColumns,
                  crossAxisSpacing: gridSpacing,
                  mainAxisSpacing: gridSpacing,
                  childAspectRatio: 1.0,
                ),
                itemCount: 12,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.blue.shade300, Colors.blue.shade600],
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.grid_view_rounded,
                            size: cardTitleFontSize * 2,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Card ${index + 1}',
                            style: TextStyle(
                              fontSize: cardTitleFontSize,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$gridColumns columns',
                            style: TextStyle(
                              fontSize: cardSubtitleFontSize,
                              color: Colors.white.withOpacity(0.9),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
