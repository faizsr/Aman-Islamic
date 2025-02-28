import 'package:aman_mobile/src/features/prayer/data/data_sources/hajj_and_ummrah_data.dart';

class HajjAndUmrahData {
  final HajjKnowledge hajjKnowledge;
  final UmrahKnowledge umrahKnowledge;

  HajjAndUmrahData({
    required this.hajjKnowledge,
    required this.umrahKnowledge,
  });

  factory HajjAndUmrahData.fromJson(Map<String, dynamic> json) {
    return HajjAndUmrahData(
      hajjKnowledge: HajjKnowledge.fromJson(json['hajj_knowledge']),
      umrahKnowledge: UmrahKnowledge.fromJson(json['umrah_knowledge']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hajj_knowledge': hajjKnowledge.toJson(),
      'umrah_knowledge': umrahKnowledge.toJson(),
    };
  }
}

class HajjKnowledge {
  final String introduction;
  final List<String> pillarsOfHajj;
  final Map<String, String> typesOfHajj;
  final Map<String, String> importantLocations;
  final List<String> stepByStepGuide;

  HajjKnowledge({
    required this.introduction,
    required this.pillarsOfHajj,
    required this.typesOfHajj,
    required this.importantLocations,
    required this.stepByStepGuide,
  });

  factory HajjKnowledge.fromJson(Map<String, dynamic> json) {
    return HajjKnowledge(
      introduction: json['introduction'],
      pillarsOfHajj: List<String>.from(json['pillars_of_hajj']),
      typesOfHajj: Map<String, String>.from(json['types_of_hajj']),
      importantLocations: Map<String, String>.from(json['important_locations']),
      stepByStepGuide: List<String>.from(json['step_by_step_guide']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'introduction': introduction,
      'pillars_of_hajj': pillarsOfHajj,
      'types_of_hajj': typesOfHajj,
      'important_locations': importantLocations,
      'step_by_step_guide': stepByStepGuide,
    };
  }
}

class UmrahKnowledge {
  final String introduction;
  final List<String> pillarsOfUmrah;
  final List<String> stepByStepGuide;

  UmrahKnowledge({
    required this.introduction,
    required this.pillarsOfUmrah,
    required this.stepByStepGuide,
  });

  factory UmrahKnowledge.fromJson(Map<String, dynamic> json) {
    return UmrahKnowledge(
      introduction: json['introduction'],
      pillarsOfUmrah: List<String>.from(json['pillars_of_umrah']),
      stepByStepGuide: List<String>.from(json['step_by_step_guide']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'introduction': introduction,
      'pillars_of_umrah': pillarsOfUmrah,
      'step_by_step_guide': stepByStepGuide,
    };
  }
}

HajjAndUmrahData loadHajjAndUmrahData() {
  return HajjAndUmrahData.fromJson(hajjAndUmrahData);
}
