import 'package:equatable/equatable.dart';

/// Represents a single tile on the puzzle grid.
class Tile extends Equatable {
  final int id;          // Unique tile ID (0 = empty)
  final int value;       // Display value or color index
  final int row;
  final int col;

  const Tile({
    required this.id,
    required this.value,
    required this.row,
    required this.col,
  });

  bool get isEmpty => id == 0;

  Tile copyWith({int? id, int? value, int? row, int? col}) {
    return Tile(
      id: id ?? this.id,
      value: value ?? this.value,
      row: row ?? this.row,
      col: col ?? this.col,
    );
  }

  @override
  List<Object?> get props => [id, value, row, col];
}
