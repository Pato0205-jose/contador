
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pato/features/counter/data/models/counter_model.dart';

abstract class CounterLocalDataSource {
  Future<CounterModel> getCounter();
  Future<void> cacheCounter(CounterModel counter);
}

const CACHED_COUNTER = 'CACHED_COUNTER';

class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  final SharedPreferences sharedPreferences;

  CounterLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<CounterModel> getCounter() {
    final jsonString = sharedPreferences.getString(CACHED_COUNTER);
    if (jsonString != null) {
      return Future.value(CounterModel.fromJson({'value': int.parse(jsonString)}));
    } else {
      return Future.value(const CounterModel(value: 0));
    }
  }

  @override
  Future<void> cacheCounter(CounterModel counter) {
    return sharedPreferences.setString(
      CACHED_COUNTER,
      counter.value.toString(),
    );
  }
}
