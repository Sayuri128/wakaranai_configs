import 'package:capyscript/Interpreter/interpreter.dart';
import 'package:test/test.dart';

import '../helpers/script_bundle.dart';
import '../helpers/scraper_helpers.dart';

Future<dynamic> runWithProtobuf(String body) {
  final String module = bundleScript(scriptPath('shared/protobuf.capyscript'));
  return Interpreter(data: '$module\n$body').runFunction('main');
}

void main() {
  test('a written message reads back field by field', () async {
    final result = await runWithProtobuf(r'''
function main() {
    inner = new ProtoWriter();
    inner.varint(1, 300);
    writer = new ProtoWriter();
    writer.varint(1, 36);
    writer.text(2, "Märtial World");
    writer.message(3, inner);
    writer.wrappedString(4, "wrapped");
    writer.wrappedInt(5, 176);
    writer.flag(6, true);
    reader = new ProtoReader(writer.bytes, 0, writer.bytes.length);
    values = [];
    field = reader.next();
    while(field != null) {
        number = field["field"];
        if(number == 1) {
            values.push(reader.varint());
        } else if(number == 2) {
            values.push(reader.text());
        } else if(number == 3) {
            nested = reader.message();
            nested.next();
            values.push(nested.varint());
        } else if(number == 4) {
            values.push(reader.wrappedString());
        } else if(number == 5) {
            values.push(reader.wrappedInt());
        } else {
            values.push(reader.flag());
        }
        field = reader.next();
    }
    return values;
}
''');
    expect(result, [36, 'Märtial World', 300, 'wrapped', 176, true]);
  });

  test('unknown fields of every wire type are skipped', () async {
    final result = await runWithProtobuf(r'''
function main() {
    bytes = [8, 150, 1, 17, 1, 2, 3, 4, 5, 6, 7, 8, 26, 2, 65, 66, 45, 1, 2, 3, 4, 48, 7];
    reader = new ProtoReader(bytes, 0, bytes.length);
    kept = -1;
    field = reader.next();
    while(field != null) {
        if(field["field"] == 6) {
            kept = reader.varint();
        } else {
            reader.skip(field["wire"]);
        }
        field = reader.next();
    }
    return kept;
}
''');
    expect(result, 7);
  });

  test('grpc-web frames wrap and unwrap a message', () async {
    final result = await runWithProtobuf(r'''
function main() {
    writer = new ProtoWriter();
    writer.varint(1, 56);
    frame = grpcWebFrame(writer);
    trailer = [128, 0, 0, 0, 2, 97, 98];
    for(i = 0; i < trailer.length; i = i + 1) {
        frame.push(trailer[i]);
    }
    reader = grpcWebMessage(frame);
    reader.next();
    return [frame.sublist(0, 5), reader.varint()];
}
''');
    expect(result, [
      [0, 0, 0, 0, 2],
      56
    ]);
  });
}
