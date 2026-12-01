import std;

long[] readInput() {
  return readText("in/day1.txt")
    .splitLines
    .map!(l => l.to!long)
    .array;
}

long solve(string Op)(long[] inputs) {
  auto gs = inputs.dup.sort.group.array;
  gs.topN!("a[1] " ~ Op ~ " b[1]")(3);
  return gs.take(3).map!"a[0]".reduce!"a * b";
}

void main() {
  auto i = readInput();
  writeln(solve!">"(i));
  writeln(solve!"<"(i));
}
