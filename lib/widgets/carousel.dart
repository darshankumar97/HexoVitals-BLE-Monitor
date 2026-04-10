import 'package:flutter/material.dart';
import 'package:flutter_blue/flutter_blue.dart';
import 'package:scoped_model/scoped_model.dart';

import '../model/bluetooth.dart';
import '../util/theme.dart';

class Carousel extends StatelessWidget {
  const Carousel({Key key, this.onTap}) : super(key: key);

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ScopedModelDescendant<Bluetooth>(
      builder: (context, child, model) {
        var items = model.scanResults.values.toList();
        return _buildCarousel(context, items);
      }
    );
  }

  Widget _buildCarousel(BuildContext context, List<ScanResult> scanResults) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Spacer(),
        _buildCarouselTitle(context, scanResults),
        Spacer(),
        SizedBox(
          height: 450.0,
          child: PageView.builder(
            controller: PageController(viewportFraction: 0.85),
            itemBuilder: (BuildContext context, int itemIndex) {
                return _buildCarouselItem(context, scanResults.elementAt(itemIndex), itemIndex);
            },
            itemCount: scanResults.length,
          ),
        ),
        Spacer(flex: 5),
      ],
    );
  }

  Widget _buildCarouselTitle(BuildContext context, List<ScanResult> scanResults) {
    var title = scanResults.length == 1 ? "Found Hexoskin device" : "Found Hexoskin devices";
    return Text(
      title,
      style: TextStyle(
        color: HxColors.textPrimary,
        fontSize: 20.0,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _buildCarouselItem(BuildContext context, ScanResult result, int itemIndex) {
    return Stack(
      alignment: Alignment.topCenter,
      children: <Widget>[
        _buildButtonBoxOutside(result),
        _buildButtonBoxInside(),
        Column(
          children: <Widget>[
            Spacer(flex: 4),
            Container(
              height: 285.0,
              width: 200.0,
              decoration: BoxDecoration(
                color: HxColors.surface,
                borderRadius: BorderRadius.circular(28.0),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: HxColors.shadow,
                    blurRadius: 16.0,
                    offset: Offset(0.0, 8.0),
                  ),
                ],
              ),
              child: Icon(
                Icons.bluetooth_audio,
                size: 120.0,
                color: HxColors.primary,
              ),
            ),
            Spacer(),
            _buildButtonBoxTitle(result.device.name),
            Spacer(flex: 2),
          ],
        ),
        ScopedModelDescendant<Bluetooth>(
          builder: (context, child, model) {
            return InkWell(
              onTap: () {
                model.connect(result.device);
                onTap();
              },
            );
          }
        )
      ],
    );
  }

  Widget _buildButtonBoxOutside(ScanResult result) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 12.0),
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: HxColors.surface,
        borderRadius: BorderRadius.circular(20.0),
        shape: BoxShape.rectangle,
        border: new Border.all(
            color: HxColors.border,
            width: 1.0,
            style: BorderStyle.solid
        ),
      ),
    );
  }

  Widget _buildButtonBoxInside() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 18.0),
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFD),
        borderRadius: BorderRadius.circular(18.0),
        shape: BoxShape.rectangle,
        boxShadow: <BoxShadow>[
          new BoxShadow(
            color: HxColors.shadow,
            blurRadius: 12.0,
            offset: Offset(0.0, 6.0),
          ),
        ],
      ),
    );
  }

  Widget _buildButtonBoxTitle(String deviceName) {
    return Column(
      children: <Widget>[
        Padding(
          padding: EdgeInsets.all(12.0),
          child: Text(
            deviceName,
            style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w700,
                color: HxColors.textPrimary),
          ),
        )
      ],
    );
  }
}