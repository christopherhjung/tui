
pub const LitKind = enum{
  int,
  string
};

pub const Lit = union(LitKind){
  int: u64,
  string: [*]u8
};

pub const ExprKind = enum{
  infix,
  lit
};

pub const Expr = union(ExprKind){
  infix: struct{*Expr, *Expr},
  lit: Lit
};

pub const Module = struct{

};