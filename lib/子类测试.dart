class Model {}

class ModelA extends Model {}

void main() {
  ModelA modelA = ModelA();

  if (modelA is Model) {
    print("modelA is an instance of Model");
  }
}
