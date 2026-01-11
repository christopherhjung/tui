
const TokenKind = @import("token.zig").TokenKind;
const Token = @import("token.zig").Token;
const Span = @import("token.zig").Span;
pub const Lexer = struct{
  source: []const u8,
  span: Span,

  pub fn new(source: []const u8) Lexer{
    return Lexer{
      .source = source,
      .span = Span.new(),
    };
  }

  pub fn finish(self: *Lexer, kind: TokenKind) Token{
    return Token{
      .kind = kind,
      .span = self.span
    };
  }

  pub fn advance_finish(self: *Lexer, kind: TokenKind) Token{
    self.advance();
    return self.finish(kind);
  }

  pub fn advance(self: *Lexer) void {
    self.span.end += 1;
  }

  pub fn current(self: *Lexer) u8{
    if(self.span.end >= self.source.len)
      return 0;
    return self.source[self.span.end];
  }

  pub fn is(self: *Lexer, val: u8) bool{
    return current(self) == val;
  }

  pub fn consume(self: *Lexer, val: u8) bool{
    if(self.is(val)){
      self.advance();
      return true;
    }

    return false;
  }

  pub fn next(self: *Lexer) Token{
    self.span.begin = self.span.end;

    switch(self.current()){
      '+' => return self.advance_finish(TokenKind.Plus),
      '-' => return self.advance_finish(TokenKind.Minus),
      '*' => return self.advance_finish(TokenKind.Star),
      '~' => return self.advance_finish(TokenKind.Tilde),
      '|' => return self.advance_finish(TokenKind.Or),
      '&' => return self.advance_finish(TokenKind.Amp),
      '=' => return self.advance_finish(TokenKind.Assign),
      ' ', '\t', '\n', '\r' => {
        while(true){
          self.advance();
          switch(self.current()){
            ' ', '\t', '\n', '\r' => continue,
            else => break
          }
        }
        return self.finish(TokenKind.Whitespace);
      },
      '/' => {
        self.advance();
        if(!self.consume('*')){
          return self.finish(TokenKind.Slash);
        }

        var depth: u32 = 1;
        while(depth > 0){
          if(self.consume('/')){
            if(self.consume('*'))
              depth += 1;
          }else if(self.consume('*')){
            if(self.consume('/'))
              depth -= 1;
          }else{
            self.advance();
          }
        }

        return self.finish(TokenKind.Comment);
      },
      '0' ... '9' => {
        while(true){
          self.advance();
          switch(self.current()){
            '0' ... '9' => continue,
            else => break
          }
        }
        return self.finish(TokenKind.Number);
      },
      'a' ... 'z', 'A' ... 'Z', '_' => {
        while(true){
          self.advance();
          switch(self.current()){
            'a' ... 'z', 'A' ... 'Z', '_' => continue,
            else => break
          }
        }
        return self.finish(TokenKind.Ident);
      },
      0 => return self.finish(TokenKind.End),
      else => return self.finish(TokenKind.Error)
    }
  }
};
