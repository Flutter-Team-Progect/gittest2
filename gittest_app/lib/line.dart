import 'package:flutter/material.dart';
import 'package:gittest_app/developer_data.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Line extends StatefulWidget {
  final List<DeveloperData> data;

  const Line({super.key, required this.data});

  @override
  State<Line> createState() => _LineState();
}

class _LineState extends State<Line> {
  // Property
  late TooltipBehavior tooltipBehavior;

  @override
  void initState() {
    super.initState();
    tooltipBehavior = TooltipBehavior(enable: true); // 마우스 올렸을 때 나오는 도움말
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Line Chart'),
      ),
      body: Center(
        child: SizedBox(
          width: 380,
          height: 600,
          child: SfCartesianChart(
            title: ChartTitle(
              text: "Yearly Growth in the Tlutter Community\n\n"
            ),
            tooltipBehavior: tooltipBehavior,
            legend: Legend(isVisible: true), //범례 (어떤 그래프인지 이름)
            series: [
              // ColumnSeries : 세로축 막대 그래프
              // BarSeries : 가로축 막대 그래프
              LineSeries<DeveloperData,int>( //여기만 바꾸면 바에서 라인으로 //타입 주기
                name: 'Site수',
                dataSource: widget.data,
                xValueMapper: (DeveloperData developers, _) => developers.year, //X축
                yValueMapper: (DeveloperData developers, _) => developers.developers, //y축
                dataLabelSettings: DataLabelSettings(isVisible: true), //차트 위의 숫자
                enableTooltip: true, // 클릭할 때 숫자
              )
            ],
            //X축을 Category로 표현 (문자)
            primaryXAxis: CategoryAxis(
              title: AxisTitle(text: '년도'),
            ),
            //Y촉은 숫자로 표현
            primaryYAxis: NumericAxis(
              title: AxisTitle(text: '사이트 수'),
            ),
          ),
        ),
      ),
    );
  }
}