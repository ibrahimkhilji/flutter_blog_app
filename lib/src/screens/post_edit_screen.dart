import 'package:flutter/material.dart';
import 'package:flutter_blog_sample/src/providers/new_post_provider.dart';
import 'package:flutter_blog_sample/src/providers/post_provider.dart';
import 'package:provider/provider.dart';
import '../models/post.dart';

class PostEditScreen extends StatefulWidget {
  final Post? post;
  const PostEditScreen({super.key, this.post});

  @override
  State<PostEditScreen> createState() => _PostEditScreenState();
}

class _PostEditScreenState extends State<PostEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _title;
  late String _body;

  @override
  void initState() {
    super.initState();
    _title = widget.post?.title ?? '';
    _body = widget.post?.body ?? '';
  }

  void _savePost() {
    if (!_formKey.currentState!.validate()) {
      return; // If form is not valid, do nothing.
    }
    _formKey.currentState!.save();

    // If widget.post is null, we are creating a NEW post.
    if (widget.post == null) {
      // Get the NewPostsProvider. listen: false is important here.
      final newPostsProvider = Provider.of<NewPostsProvider>(
        context,
        listen: false,
      );

      // Create the new post object
      final newPost = Post(
        id: DateTime.now().millisecondsSinceEpoch, // Unique ID based on time
        title: _title,
        body: _body,
        userId: 999, // Custom ID for locally created posts
        tags: ['local', 'flutter'],
        reactions: 0,
      );

      // Add the post using the provider
      newPostsProvider.addPost(newPost);
    } else {
      // Otherwise, we are editing an EXISTING post from the main feed.
      final postsProvider = Provider.of<PostsProvider>(context, listen: false);
      postsProvider.updatePost(
        widget.post!.copyWith(title: _title, body: _body),
      );
    }
    // Go back to the previous screen
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.post == null ? 'Create Post' : 'Edit Post'),
        actions: [
          IconButton(icon: const Icon(Icons.save), onPressed: _savePost),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _title,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter a title' : null,
                onSaved: (value) => _title = value!,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: TextFormField(
                  initialValue: _body,
                  decoration: const InputDecoration(
                    labelText: 'Body',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  validator: (value) =>
                      value!.isEmpty ? 'Please enter the body' : null,
                  onSaved: (value) => _body = value!,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
