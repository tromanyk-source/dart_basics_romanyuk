class CsvParser {
  static List<List<String>> parse(String content) {
    final csv = content.startsWith('\uFEFF') ? content.substring(1) : content;
    if (csv.isEmpty) {
      return [];
    }

    final rows = <List<String>>[];
    var row = <String>[];
    final field = StringBuffer();
    var insideQuotes = false;

    for (var index = 0; index < csv.length; index++) {
      final character = csv[index];

      if (insideQuotes) {
        if (character == '"') {
          if (index + 1 < csv.length && csv[index + 1] == '"') {
            field.write('"');
            index++;
          } else {
            insideQuotes = false;
          }
        } else {
          field.write(character);
        }
        continue;
      }

      if (character == '"') {
        if (field.length > 0) {
          throw FormatException('Unexpected quote at position $index.');
        }
        insideQuotes = true;
      } else if (character == ',') {
        row.add(field.toString());
        field.clear();
      } else if (character == '\n' || character == '\r') {
        row.add(field.toString());
        rows.add(row);
        row = [];
        field.clear();
        if (character == '\r' &&
            index + 1 < csv.length &&
            csv[index + 1] == '\n') {
          index++;
        }
      } else {
        field.write(character);
      }
    }

    if (insideQuotes) {
      throw const FormatException('CSV contains an unclosed quoted field.');
    }
    if (!csv.endsWith('\n') && !csv.endsWith('\r')) {
      row.add(field.toString());
      rows.add(row);
    }
    return rows;
  }
}
