import 'package:flutter/material.dart';
import 'package:se380_in_class/run_my_loop.dart';
import 'package:se380_in_class/student_list_page.dart';

class Person {
  String name;
  int age;

  Person({this.name = '', this.age = 0});

  void printMe() {
    print('Name: $name, Age: $age');
  }
}

class Teacher extends Person {
  String subject;

  Teacher({this.subject = '', String name = '', int age = 0})
    : super(name: name, age: age);

  @override
  void printMe() {
    super.printMe();
    print('Subject: $subject');
  }
}

int add(int a, int b) => a + b;

void learnAboutLists() {
  print('let\'s lear about lists');

  final myList = [1, 2, 3, 4, 5];
  print(myList);

  print(myList[0].isEven);

  // type promotion

  final List<Person> pl = [
    new Teacher(subject: 'Math', name: 'Ufuk'),
    for (int i = 1; i <= 5; i++) new Person(name: 'Alice$i'),
    new Person(name: 'Alice1'),
    if (myList.length == 4)
      new Teacher(subject: 'Math', name: 'Kaan')
    else
      new Person(name: 'Somebody'),
    new Person(name: 'Alice2'),
  ];

  print('WILL PRINT ALL');
  // for (final p in pl) {
  //   p.printMe();
  // }
  // pl.forEach(myFunc);

  pl
      .where((p) => p.name.toLowerCase().startsWith('a'))
      .forEach((p) => p.printMe());
  List<String> firstNames = pl.map((p) => p.name).toList();

  print('PRINTED ALL');

  printPersonOrTeacher(pl[0]);
  printPersonOrTeacher(pl[1]);

  int i;

  var isfour = 1 == 1;
  final double numberOfStudents;

  if (isfour) {
    numberOfStudents = 4;
  } else {
    numberOfStudents = 5;
  }

  print(numberOfStudents);
}

void printPersonOrTeacher(Person p1) {
  if (p1 is Teacher) {
    print('P1 is a teacher!!!');
    print(p1.subject);
  } else {
    print('P1 is not a teacher!!!');
  }
}

void main() {
  learnAboutLists();
  print('Hello, Flutter!');
  runMyLoop(howManyTimes: 10);

  MyApp m = new MyApp(greeting: 'Hello, Flutter!!!!!!!!!@@@');
  MyApp m2 = m;
  runApp(m2);
}

class MyApp extends StatelessWidget {
  final String greeting;

  // MyApp(String greeting) : greeting = greeting {
  MyApp({this.greeting = ''}) {
    print("executed immediately");
  }

  @override
  Widget build(BuildContext context) {
    return new MaterialApp(
      theme: new ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      title: 'My Nice Demo',
      home: MyHomePage(title: greeting),
    );
  }
}

class MyNewStatefulWidget extends StatefulWidget {
  final int val;
  const MyNewStatefulWidget({super.key, required this.val});

  @override
  State<MyNewStatefulWidget> createState() => _MyNewStatefulWidgetState();
}

class _MyNewStatefulWidgetState extends State<MyNewStatefulWidget> {
  int val = 0;
  @override
  void initState() {
    super.initState();
    print('initState called');
    print('val: ${widget.val}');
    val = widget.val;
  }

  @override
  void dispose() {

    super.dispose();
  }

  @override
  void didUpdateWidget(covariant MyNewStatefulWidget oldWidget) {
    print('old value in widget: ${oldWidget.val}');
    print('new value in widget: ${widget.val}');
    print('current value in state: $val');
    // TODO: implement didUpdateWidget
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Text('${widget.val}');
  }
}


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: new Text(widget.title),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 200,
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                FlutterLogo(),
                Positioned.fill(
                  child: Center(child: Text('HELLO')),
                ),
                Positioned(
                  left: 50,
                  bottom: 30,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text('Header of my list'),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min, // works only when parent gives loose constraints
                mainAxisAlignment: MainAxisAlignment.end, // what we will do with the extra space
                  // ^works only when there is extra space. MainAxisSize.min prevents extra space
                children: [
                  Align(
                    alignment: Alignment.bottomRight,
                    child: ElevatedButton(
                      onPressed: () {
                        print('Button pressed!');
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => StudentListPage(),
                          ),
                        );
                      },
                      child: Text('THE BUTTON'),
                    ),
                  ),
                  PressedText(),
                  PressedText(),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text('Not flexible or expanded'),
                      // almost never makes sense to use Flexible
                      Flexible( //does not grow, shrinks if needed
                        flex: 3,
                        child: ColoredBox(
                          color: Colors.red,
                          child: IconButton(
                            onPressed: () {
                              print('minus');
                            },
                            icon: Icon(Icons.remove),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 10,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text('$_counter', style: TextStyle(fontSize: 23)),
                            Icon(Icons.check),
                          ],
                        ),
                      ),
                      Expanded( // both grows and shrinks
                        flex: 3,
                        child: ColoredBox(
                          color: Colors.green,
                          child: IconButton(
                            onPressed: () {
                              print('plus');
                            },
                            icon: Icon(Icons.add),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_counter % 5 == 0)
                    Text('Not showing the stateful widget')
                  else
                    SubCounter(counter: _counter),
                  for (var i = 0; i < 20; ++i)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('Line number $i'),
                    ),
                ],
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('BOTTOM'),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: Row(children: [const Center(child: const Icon(Icons.zoom_in))]),
      ),
    );
  }
}


class SubCounter extends StatefulWidget {
  SubCounter({
    super.key,
    required this.counter,
  });

  final int counter;

  @override
  State<SubCounter> createState() => _SubCounterState();
}

class _SubCounterState extends State<SubCounter> {
  int counter = 0;
  @override
  void initState() {
    super.initState();
    counter = widget.counter;
  }
  @override
  void didUpdateWidget(covariant SubCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.counter != widget.counter) {
      counter = widget.counter;
    }
    print('did uptade');
  }
  @override
  void dispose() {
    print('SUBCOUNTER DISPOSED');
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '${counter}',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        IconButton(onPressed: () {
          setState(() {
            counter++;
          });
        }, icon: Icon(Icons.add))
      ],
    );
  }
}

class PressedText extends StatelessWidget {
  PressedText();

  @override
  Widget build(BuildContext context) {
    return Text(
      'Pressed the button hello:',
      style: TextStyle(color: Colors.red, fontSize: 24),
    );
  }
}
