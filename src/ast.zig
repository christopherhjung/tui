
const LitKind = enum{
  int,
  string
};

const Lit = union(LitKind){
  int: u64,
  string: [*]u8
};

const ExprKind = enum{
  infix,
  lit
};

const Expr = union(ExprKind){
  infix: struct{*Expr, *Expr},
  lit: Lit
};

const Module = struct{

};