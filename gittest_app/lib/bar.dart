import 'package:flutter/material.dart';
import 'package:gittest_app/developer_data.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Bar extends StatefulWidget {
  // Property
  final List<DeveloperData> chartData;

  // Constructor
  const Bar({super.key, required this.chartData});

  @override
  State<Bar> createState() => _BarState();
}

class _BarState extends State<Bar> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bar Chart'),
      ),
      body: Center(
        child: SizedBox(
          width: 380,
          height: 600,
          child: SfCartesianChart(
            title: ChartTitle(
              text: 'Yearly Growth in the Flutter Community'
            ),
            tooltipBehavior: TooltipBehavior(),
            series: [
              ColumnSeries<DeveloperData, int>( // 세로축 막대 그래프
                name: 'Site 수',
                dataSource: widget.chartData,
                xValueMapper: (DeveloperData developers, _) => developers.year,
                yValueMapper: (DeveloperData developers, _) => developers.developers,
                dataLabelSettings: DataLabelSettings(isVisible: true),
              ),
            ],
            primaryXAxis: CategoryAxis(
              title: AxisTitle(text : '년도'),
            ),
            primaryYAxis: NumericAxis(
              title: AxisTitle(text: '사이트 수'),
            ),
          ),
        ),
      ),
    );
  }
}