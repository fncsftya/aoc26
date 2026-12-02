my $in = "in/day2.txt".IO.slurp.comb;

sub solve(@xs) {
  my $p = ("roygbv".comb xx *).flat.skip.iterator;
  [+] @xs.map({ 1 + Seq.new($p).first($_,:k) })
}

say $in.&solve;
say $in.sort({ "roygbv".comb.reverse.rotate(-1).index($_) }).&solve;
