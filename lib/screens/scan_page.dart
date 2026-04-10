import 'package:flutter/material.dart';
import 'package:scoped_model/scoped_model.dart';
import 'package:flutter_blue/flutter_blue.dart';

import '../model/bluetooth.dart';
import '../screens/device_page.dart';
import '../util/theme.dart';
import '../widgets/carousel.dart';

class ScanPage extends StatelessWidget {
  ScanPage({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScopedModelDescendant<Bluetooth>(
      builder: (context, child, model) {
        return new Scaffold(
          appBar: new AppBar(
            title: Text("HxFlutter"),
          ),
          body: new Stack(
            children: <Widget>[
              (model.isScanning) ? _buildProgressBarTile() : new Container(),
              _buildBackgroundWidget(context, model),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProgressBarTile() {
    return new LinearProgressIndicator(
      backgroundColor: HxColors.border,
      valueColor: AlwaysStoppedAnimation<Color>(HxColors.secondary),
    );
  }

  Widget _buildBackgroundWidget(BuildContext context, Bluetooth model) {
    var items = model.scanResults.values.toList();
    if (items.isNotEmpty && !model.isScanning) {
      return Stack(
        children: <Widget>[
          _buildScanAgainButton(model),
          Carousel(onTap: () => onTap(context),),
        ],
      );
    } else if (model.isScanning) {
      return _buildScanningBackground();
    } else {
      startBluetooth(model);
      return _buildWaitingScanningBackground(model);
    }
  }

  Widget _buildScanAgainButton(Bluetooth model) {
    if (!model.isScanning) {
      return Container(
          padding: const EdgeInsets.all(18.0),
          alignment: Alignment.bottomRight,
          child: new FloatingActionButton(
            child: new Icon(Icons.search),
            onPressed: model.startScan,
          )
      );
    } else {
      return Container();
    }
  }

  Widget _buildScanningBackground() {
    return SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              height: 170.0,
              width: 170.0,
              decoration: BoxDecoration(
                color: HxColors.surface,
                shape: BoxShape.circle,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: HxColors.shadow,
                    blurRadius: 18.0,
                    offset: Offset(0.0, 8.0),
                  ),
                ],
              ),
              child: Icon(
                Icons.bluetooth_searching,
                size: 92.0,
                color: HxColors.primary,
              ),
            ),
            SizedBox(height: 24),
            new Text(
              "Scanning...",
              style: TextStyle(
                color: HxColors.textPrimary,
                fontSize: 14.0,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
            ),
          ],
        )
    );
  }

  Widget _buildWaitingScanningBackground(Bluetooth model) {
    return SizedBox.expand(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          _buildScanButton(model),
          SizedBox(height: 22),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            decoration: BoxDecoration(
              color: HxColors.surface,
              borderRadius: BorderRadius.circular(14.0),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: HxColors.shadow,
                  blurRadius: 12.0,
                  offset: Offset(0.0, 4.0),
                ),
              ],
            ),
            child: new Text(
              "Press the bouton to scan",
              style: TextStyle(
                color: HxColors.textPrimary,
                fontSize: 14.0,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanButton(Bluetooth model) {
    return Container(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(42.0),
          onTap: model.startScan,
          child: Container(
            height: 250,
            width: 250,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(42.0),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[
                  HxColors.primary,
                  HxColors.secondary,
                ],
              ),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: HxColors.shadow,
                  blurRadius: 22.0,
                  offset: Offset(0.0, 10.0),
                ),
              ],
            ),
            child: Icon(
              Icons.bluetooth,
              size: 120.0,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  void startBluetooth(Bluetooth model) {
    if (!model.isConnected && model.state != BluetoothState.on) {
      model.init();
    }
  }

  void onTap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DevicePage()),
    );
  }
}