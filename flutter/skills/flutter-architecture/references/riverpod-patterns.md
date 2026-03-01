# Riverpod Patterns Reference

## AsyncNotifierProvider (preferred for mutable async state)

```dart
// domain/entities/user.dart
class User {
  const User({required this.id, required this.name});
  final String id;
  final String name;
}

// presentation/providers/user_provider.dart
@riverpod
class UserNotifier extends _$UserNotifier {
  @override
  Future<User> build(String userId) async {
    return ref.watch(userRepositoryProvider).getUser(userId);
  }

  Future<void> updateName(String name) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(userRepositoryProvider).updateUser(userId, name: name),
    );
  }
}
```

## Provider Scoping

```dart
// Scoped to a widget subtree using ProviderScope overrides
ProviderScope(
  overrides: [
    currentUserIdProvider.overrideWithValue(userId),
  ],
  child: UserProfileScreen(),
)
```

## Dependency Between Providers

```dart
@riverpod
Future<List<Post>> userPosts(UserPostsRef ref, String userId) async {
  // ref.watch makes this provider refresh when userProvider changes
  final user = await ref.watch(userProvider(userId).future);
  return ref.watch(postRepositoryProvider).getPostsFor(user.id);
}
```

## Family Providers

```dart
@riverpod
Future<Post> post(PostRef ref, String postId) async {
  return ref.watch(postRepositoryProvider).getPost(postId);
}

// Usage:
ref.watch(postProvider('post-123'))
```

## Listening for Side Effects

```dart
// In a widget's build method:
ref.listen<AsyncValue<void>>(
  submitFormProvider,
  (previous, next) {
    next.whenOrNull(
      error: (error, _) => showErrorSnackBar(context, error.toString()),
      data: (_) => context.go('/success'),
    );
  },
);
```

## Testing with ProviderContainer

```dart
test('userNotifier updates name', () async {
  final container = ProviderContainer(
    overrides: [
      userRepositoryProvider.overrideWithValue(FakeUserRepository()),
    ],
  );
  addTearDown(container.dispose);

  await container.read(userNotifierProvider('user-1').future);
  await container.read(userNotifierProvider('user-1').notifier).updateName('Alice');

  final state = container.read(userNotifierProvider('user-1'));
  expect(state.value?.name, 'Alice');
});
```
