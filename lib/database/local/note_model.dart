class NoteModel {
  int? id;
  String title;
  String description;

  // Constructor with required parameters:
  NoteModel({
    this.id,
    required this.title,
    required this.description,
  }); 

  // Convert to Map so that SQlite can read it:
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
    };
  }

  // Convert to dart object so that UI can read it:
  factory NoteModel.fromMap(Map<String, dynamic> map){
    return NoteModel(
      id: map['id'],
      title: map['title'], 
      description: map['description']
      );
  }
}