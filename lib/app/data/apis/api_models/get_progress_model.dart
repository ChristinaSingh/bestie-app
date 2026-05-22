class GetProgress {
  String? userId;
  Progress? progress;

  GetProgress({this.userId, this.progress});

  GetProgress.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    progress = json['progress'] != null
        ? new Progress.fromJson(json['progress'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    if (this.progress != null) {
      data['progress'] = this.progress!.toJson();
    }
    return data;
  }
}

class Progress {
  Map<String, int>? items;

  Progress({this.items});

  Progress.fromJson(Map<String, dynamic> json) {
    items = {};
    json.forEach((key, value) {
      items![key] = value is int ? value : int.tryParse(value.toString()) ?? 0;
    });
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (items != null) {
      items!.forEach((key, value) {
        data[key] = value;
      });
    }
    return data;
  }
}

