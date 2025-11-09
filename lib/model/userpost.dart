class Userpost {
  final String userImg;
  final String username;
  final String time;
  final String postConent;
  final String posting;
  final String numComments;
  final String numShare;
  bool isLike;

  Userpost({
    required this.userImg,
    required this.username,
    required this.time,
    required this.postConent,
    required this.posting,
    required this.numComments,
    required this.numShare,
    required this.isLike,
  });
}