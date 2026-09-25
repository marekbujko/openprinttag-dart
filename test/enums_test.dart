import 'package:open_print_tag/src/enums/enums.dart';
import 'package:test/test.dart';

void main() {
  test('MaterialTypeEnum exposes numeric default properties', () {
    final Map<String, num>? props = MaterialTypeEnum.PLA.defaultProperties;
    expect(props?['density'], 1.24);
    expect(props?['min_print_temperature'], 180);
    expect(MaterialTypeEnum.EVA.defaultProperties, isNull);
  });

  test('TagsEnum resolves newly added tags by key', () {
    expect(TagsEnum.byKey(73), TagsEnum.uv_resistant);
    expect(TagsEnum.byKey(74), TagsEnum.acetone_soluble);
  });
}
