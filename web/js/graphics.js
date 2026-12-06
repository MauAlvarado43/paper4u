function grafica2(){

var decimal_data = [];
for (var x = 0; x <= 360; x += 10) {
  decimal_data.push({
    x: x,
    y: 1.5 + 1.5 * Math.sin(Math.PI * x / 180).toFixed(4)
  });
}
window.m = Morris.Line({
  element: 'graph2',
  data: decimal_data,
  xkey: 'x',
  ykeys: ['y'],
  labels: ['sin(x)'],
  parseTime: false,
  hoverCallback: function (index, options, default_content, row) {
    return default_content.replace("sin(x)", "1.5 + 1.5 sin(" + row.x + ")");
  },
  xLabelMargin: 10,
  integerYLabels: true
});
}
function grafica1(){
new Morris.Line({
  // ID of the element in which to draw the chart.
  element: 'graph1',
  // Chart data records -- each entry in this array corresponds to a point on
  // the chart.
  data: [
    { year: '2008', value: 20, value2: 44  },
    { year: '2009', value: 10, value2: 43 },
    { year: '2010', value: 5, value2: 21 },
    { year: '2011', value: 5, value2: 25 },
    { year: '2012', value: 20, value2: 1 }
  ],
  // The name of the data record attribute that contains x-values.
  xkey: 'year',
  // A list of names of data record attributes that contain y-values.
  ykeys: ['value','value2'],
  // Labels for the ykeys -- will be displayed when you hover over the
  // chart.
  labels: ['Uno','Dos'],

  resize:true,

  lineColors:['#C14D9F','#2CB4AC']
});
}
function grafica3(){
  Morris.Bar({
  element: 'graph3',
  axes: false,
  data: [
    {x: '2011 Q1', y: 3, z: 2, a: 3},
    {x: '2011 Q2', y: 2, z: null, a: 1},
    {x: '2011 Q3', y: 0, z: 2, a: 4},
    {x: '2011 Q4', y: 2, z: 4, a: 3}
  ],
  xkey: 'x',
  ykeys: ['y', 'z', 'a'],
  labels: ['Y', 'Z', 'A']
});
}
function grafica4(){
Morris.Area({
  element: 'graph4',
  behaveLikeLine: true,
  data: [
    {x: '2011 Q1', y: 3, z: 3},
    {x: '2011 Q2', y: 2, z: 1},
    {x: '2011 Q3', y: 2, z: 4},
    {x: '2011 Q4', y: 3, z: 3}
  ],
  xkey: 'x',
  ykeys: ['y', 'z'],
  labels: ['Y', 'Z']
});
}
function grafica5(){
Morris.Bar({
  element: 'graph5',
  data: [
    {x: '2011 Q1', y: 3, z: 2, a: 3},
    {x: '2011 Q2', y: 2, z: null, a: 1},
    {x: '2011 Q3', y: 0, z: 2, a: 4},
    {x: '2011 Q4', y: 2, z: 4, a: 3}
  ],
  xkey: 'x',
  ykeys: ['y', 'z', 'a'],
  labels: ['Y', 'Z', 'A'],
  stacked: true
});
}
function grafica6(){
var day_data = [
  {"period": "2012-10-01", "licensed": 3407},
  {"period": "2012-09-30", "sorned": 0},
  {"period": "2012-09-29", "sorned": 618},
  {"period": "2012-09-20", "licensed": 3246, "sorned": 661},
  {"period": "2012-09-19", "licensed": 3257, "sorned": null},
  {"period": "2012-09-18", "licensed": 3248, "other": 1000},
  {"period": "2012-09-17", "sorned": 0},
  {"period": "2012-09-16", "sorned": 0},
  {"period": "2012-09-15", "licensed": 3201, "sorned": 656},
  {"period": "2012-09-10", "licensed": 3215}
];
Morris.Line({
  element: 'graph6',
  data: day_data,
  xkey: 'period',
  ykeys: ['licensed', 'sorned', 'other'],
  labels: ['Licensed', 'SORN', 'Other'],
  /* custom label formatting with `xLabelFormat` */
  xLabelFormat: function(d) { return (d.getMonth()+1)+'/'+d.getDate()+'/'+d.getFullYear(); },
  /* setting `xLabels` is recommended when using xLabelFormat */
  xLabels: 'day'
});
}
function grafica7(){
Morris.Donut({
  element: 'graph7',
  data: [
    {value: 70, label: 'Holi'},
    {value: 15, label: 'Estas'},
    {value: 10, label: 'Cómo'},
    {value: 5, label: 'Tu'}
  ],
  backgroundColor: '#ccc',
  labelColor: '#060',
  colors: [
    '#0BA462',
    '#39B580',
    '#67C69D',
    '#95D7BB'
  ],
  formatter: function (x) { return x + "%"}
});
}