class OptionModel {
  final int number;
  bool checked;
  bool enabled;

  OptionModel({
    required this.number,
    this.checked = false,
    this.enabled = true,
  });
}