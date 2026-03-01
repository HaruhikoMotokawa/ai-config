# Clean Architecture in Flutter — Reference

## Layer Responsibilities

### Domain Layer (zero external dependencies)

**Entities**: Plain Dart classes representing business concepts.
```dart
// No fromJson, no Flutter — just the business object
class Order {
  const Order({required this.id, required this.items, required this.status});
  final String id;
  final List<OrderItem> items;
  final OrderStatus status;

  double get total => items.fold(0, (sum, item) => sum + item.price);
}
```

**Repository interfaces**: Contracts that the data layer must fulfill.
```dart
abstract interface class OrderRepository {
  Future<Result<Order, AppError>> getOrder(String id);
  Future<Result<List<Order>, AppError>> listOrders({required String userId});
  Future<Result<void, AppError>> cancelOrder(String id);
}
```

**Use cases**: Single-responsibility business operations.
```dart
class CancelOrderUseCase {
  const CancelOrderUseCase(this._repository);
  final OrderRepository _repository;

  Future<Result<void, AppError>> call(String orderId) async {
    final orderResult = await _repository.getOrder(orderId);
    return orderResult.flatMap((order) {
      if (order.status == OrderStatus.delivered) {
        return Result.failure(AppError.businessRule('Cannot cancel delivered orders'));
      }
      return _repository.cancelOrder(orderId);
    });
  }
}
```

### Data Layer

**DTOs**: JSON-serializable models separate from domain entities.
```dart
@JsonSerializable()
class OrderDto {
  const OrderDto({required this.id, required this.items, required this.status});
  final String id;
  final List<OrderItemDto> items;
  final String status;

  factory OrderDto.fromJson(Map<String, dynamic> json) => _$OrderDtoFromJson(json);
  Map<String, dynamic> toJson() => _$OrderDtoToJson(this);

  Order toDomain() => Order(
    id: id,
    items: items.map((e) => e.toDomain()).toList(),
    status: OrderStatus.fromString(status),
  );
}
```

**Repository implementations**: Orchestrate data sources, handle errors, map DTOs.
```dart
class OrderRepositoryImpl implements OrderRepository {
  const OrderRepositoryImpl(this._remoteDataSource, this._localCache);
  final OrderRemoteDataSource _remoteDataSource;
  final OrderLocalCache _localCache;

  @override
  Future<Result<Order, AppError>> getOrder(String id) async {
    try {
      final dto = await _remoteDataSource.fetchOrder(id);
      await _localCache.save(dto);
      return Result.success(dto.toDomain());
    } on NetworkException catch (e) {
      // Try cache on network failure
      final cached = await _localCache.get(id);
      if (cached != null) return Result.success(cached.toDomain());
      return Result.failure(AppError.network(e.message));
    }
  }
}
```

### Presentation Layer

**Riverpod provider wires use cases:**
```dart
@riverpod
CancelOrderUseCase cancelOrderUseCase(CancelOrderUseCaseRef ref) {
  return CancelOrderUseCase(ref.watch(orderRepositoryProvider));
}

@riverpod
class OrderDetailNotifier extends _$OrderDetailNotifier {
  @override
  Future<Order> build(String orderId) async {
    final result = await ref.watch(orderRepositoryProvider).getOrder(orderId);
    return result.getOrThrow();
  }

  Future<void> cancel() async {
    final result = await ref.read(cancelOrderUseCaseProvider).call(state.value!.id);
    result.fold(
      onSuccess: (_) => ref.invalidateSelf(),
      onFailure: (error) => state = AsyncError(error, StackTrace.current),
    );
  }
}
```

## Result Type

Use a simple Result type to make errors explicit at the domain boundary:

```dart
sealed class Result<T, E> {
  const Result();

  factory Result.success(T value) = Success<T, E>;
  factory Result.failure(E error) = Failure<T, E>;

  bool get isSuccess => this is Success<T, E>;

  T getOrThrow() => switch (this) {
    Success(:final value) => value,
    Failure(:final error) => throw error as Object,
  };

  Result<U, E> flatMap<U>(Result<U, E> Function(T) f) => switch (this) {
    Success(:final value) => f(value),
    Failure() => this as Result<U, E>,
  };

  void fold({
    required void Function(T) onSuccess,
    required void Function(E) onFailure,
  }) {
    switch (this) {
      case Success(:final value): onSuccess(value);
      case Failure(:final error): onFailure(error);
    }
  }
}

final class Success<T, E> extends Result<T, E> {
  const Success(this.value);
  final T value;
}

final class Failure<T, E> extends Result<T, E> {
  const Failure(this.error);
  final E error;
}
```
