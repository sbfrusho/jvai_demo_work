Stream<int> countStream() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i; // মান পাঠাচ্ছে
  }
}

void main() {
  countStream().listen((value) {
    print("Stream পাঠাল: $value");
  });
}
