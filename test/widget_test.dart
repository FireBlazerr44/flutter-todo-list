import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_list/main.dart';

void main() {
  testWidgets('Todo list app loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    expect(find.text('Todo List'), findsOneWidget);
    expect(find.text('No todos yet. Add one above!'), findsOneWidget);
  });

  testWidgets('Can add a todo', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoApp());

    await tester.enterText(find.byType(TextField), 'Buy groceries');
    await tester.tap(find.text('Add'));
    await tester.pump();

    expect(find.text('Buy groceries'), findsOneWidget);
  });
}
