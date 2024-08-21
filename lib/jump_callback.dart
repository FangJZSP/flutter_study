void main() {}

var jumpTemp = 0;

void jump(int jumpNum, Function(int jumpTemp) jump) {
  jumpTemp = jumpNum;
  jump.call(jumpTemp);
}
