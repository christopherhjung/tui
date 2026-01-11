
pub const TokenKind = enum(u8){
  Plus,
  Minus,
  Star,
  Slash,
  Tilde,
  Or,
  Amp,
  Assign,
  Number,
  Ident,
  Whitespace,
  Comment,
  Doc,
  End,
  Error
};

pub const Span = struct{
  begin: u32 = 0,
  end: u32 = 0,

  pub fn new() Span{
    return Span{
      .begin = 0,
      .end = 0
    };
  }
};

pub const Token = struct{
  kind: TokenKind,
  span: Span,
};
