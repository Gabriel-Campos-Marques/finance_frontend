abstract class IAppNavigator {
  void go(String path);
  void push(String path);
  void replace(String path);
  void pop();
}
