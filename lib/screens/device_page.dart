import 'package:flutter/material.dart';
import 'package:scoped_model/scoped_model.dart';
import 'package:flutter_blue/flutter_blue.dart';

import '../model/bluetooth.dart';
import '../util/theme.dart';

class DevicePage extends StatelessWidget {
  DevicePage({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScopedModelDescendant<Bluetooth>(
        builder: (context, child, model) {
          return new Scaffold(
              appBar: new AppBar(
                title: Text(model.device != null ? model.device.name : "Disconnected"),
                actions: _buildActionButtons(model),
              ),
              body: new Column(
                  children: <Widget>[
                    _buildDeviceStateTile(context, model),
                    _buildDeviceMetrics(context, model)
                  ]
              )
          );
        }
    );
  }

  _buildActionButtons(Bluetooth model) {
    if (model.isConnected) {
      return <Widget>[
        new IconButton(
          icon: const Icon(Icons.cancel),
          onPressed: () => model.disconnect(),
        )
      ];
    }
  }

  _buildDeviceStateTile(BuildContext context, Bluetooth model) {
    return Container(
      margin: EdgeInsets.fromLTRB(14.0, 14.0, 14.0, 8.0),
      decoration: BoxDecoration(
        color: HxColors.surface,
        borderRadius: BorderRadius.circular(14.0),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: HxColors.shadow,
            blurRadius: 10.0,
            offset: Offset(0.0, 4.0),
          ),
        ],
      ),
      child: new ListTile(
        leading: (model.deviceState == BluetoothDeviceState.connected)
            ? Icon(Icons.bluetooth_connected, color: HxColors.secondary)
            : Icon(Icons.bluetooth_disabled, color: HxColors.textSecondary),
        title: new Text(
          'Device is ${model.deviceState.toString().split('.')[1]}',
          style: TextStyle(
            color: HxColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  _buildDeviceMetrics(BuildContext context, Bluetooth model) {
    Column column = new Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        _buildMetric("Battery", model.battery != null ? model.battery.toString() : null, "%", "battery"),
        _buildMetric("Heart rate", model.heartRate != null ? model.heartRate.toString() : null, "BPM", "heart_rate"),
        _buildMetric("Respiration rate", model.respirationRate != null ? model.respirationRate.toString() : null, "Resp/min", "breathing_rate"),
        _buildMetric("Step count", model.stepCount != null ? model.stepCount.toString() : null, null, "steps"),
        _buildMetric("Activity", model.activity != null ? model.activity.toString() : null, "G", "activity"),
        _buildMetric("Cadence", model.cadence != null ? model.cadence.toString() : null, "Steps/min", "cadence")
      ],
    );
    return column != null ? column : new Container();
  }

  _buildMetric(String name, String value, String unit, String image) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 14.0, vertical: 5.0),
      decoration: BoxDecoration(
        color: HxColors.surface,
        borderRadius: BorderRadius.circular(14.0),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: HxColors.shadow,
            blurRadius: 10.0,
            offset: Offset(0.0, 4.0),
          ),
        ],
      ),
      child: new ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 14.0, vertical: 4.0),
        leading: _buildMetricIcon(image),
        title: Text(
          name,
          style: TextStyle(color: HxColors.textPrimary, fontWeight: FontWeight.w600),
        ),
        subtitle: unit != null
            ? Text(unit, style: TextStyle(color: HxColors.textSecondary))
            : new Text(""),
        trailing: value != null
            ? Text(
                value,
                style: TextStyle(color: HxColors.primary, fontWeight: FontWeight.w700),
              )
            : new Text(""),
      ),
    );
  }

  Widget _buildMetricIcon(String image) {
    IconData iconData = Icons.show_chart;
    if (image == "battery") {
      iconData = Icons.battery_charging_full;
    } else if (image == "heart_rate") {
      iconData = Icons.favorite;
    } else if (image == "breathing_rate") {
      iconData = Icons.air;
    } else if (image == "steps") {
      iconData = Icons.directions_walk;
    } else if (image == "activity") {
      iconData = Icons.multiline_chart;
    } else if (image == "cadence") {
      iconData = Icons.timer;
    }

    return Container(
      height: 36.0,
      width: 36.0,
      decoration: BoxDecoration(
        color: const Color(0xFFEAF2FF),
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Icon(iconData, color: HxColors.primary, size: 21.0),
    );
  }
}