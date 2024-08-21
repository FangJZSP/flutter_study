void main() {
  MyRoute myRoute = MyRoute();
  myRoute.push();
}

class Route {
  void push() {
    print("push");
  }
}

class MyRoute extends Route {
  void push() {
    print("record push");
    super.push();
  }
}
