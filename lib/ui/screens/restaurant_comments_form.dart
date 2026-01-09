// YOUR CODE
import 'package:flutter/material.dart';
import '../../models/restaurant_Comment.dart';
import '../../models/restaurant.dart';
import 'package:uuid/uuid.dart';

Uuid uuid = const Uuid();

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});
  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  static const defautComment = "Your comment";
  static const List<int> rateData = [0,1,2,3,4,5];
  static const defualtDate = 0;
  // Inputs
  final _commentController = TextEditingController();
  int _rateController = defualtDate ;

  void onComment() {
    Comment newComment = Comment(
      resId: uuid.v4() ,
      star: _rateController,
      feedback: _commentController.text
    );

    Navigator.pop<Comment>(context, newComment);

    // Will be implemented later - Create and return the new grocery
  }
  @override
  void initState() {
    super.initState();

    // Initialize intputs with default settings
    _commentController.text = defautComment;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add a new item')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: _commentController,
              maxLength: 50,
              decoration: const InputDecoration(label: Text('Name')),
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [

                const SizedBox(width: 8),
                Expanded(
                  child: DropdownButtonFormField(
                    initialValue: _rateController,
                    items: rateData
                        .map(
                          (g) => DropdownMenuItem(
                            value: g,
                            child: Row(
                              children: [

                                Text(g.toString()),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _rateController = value;
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: onComment, child: const Text('Comment')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}