import 'package:flutter_test/flutter_test.dart';
import 'package:grab_job_search/core/validation/validators.dart';
void main() {
  test('validates sign-up inputs', () {
    expect(Validators.email('user@example.test'), isNull);
    expect(Validators.email('invalid'), isNotNull);
    expect(Validators.password('short'), isNotNull);
    expect(Validators.password('password123'), isNull);
    expect(Validators.phone('+351 912 345 678'), isNull);
  });
}
