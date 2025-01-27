class Designation {
  Designation({
    required this.abbreviated,
    required this.expanded,
  });

  final String? abbreviated;
  final String? expanded;

  factory Designation.fromJson(Map<String, dynamic> json) {
    return Designation(
      abbreviated: json["abbreviated"],
      expanded: json["expanded"],
    );
  }

  Map<String, dynamic> toJson() => {
        "abbreviated": abbreviated,
        "expanded": expanded,
      };
}
