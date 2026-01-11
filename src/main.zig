const std = @import("std");
const tut = @import("tut");
const ast = @import("ast.zig");
const Lexer = @import("lexer.zig").Lexer;
const TokenKind = @import("token.zig").TokenKind;
const Token = @import("token.zig").Token;
const Span = @import("token.zig").Span;

const Parser = struct{
  lexer: *Lexer,
  allocator: std.mem.Allocator,
  tokens: [4]Token,
  idx: u32,

  fn new(lexer: *Lexer, allocator: std.mem.Allocator) Parser{
    return Parser{
      .allocator = allocator,
      .lexer = lexer,
      .tokens = undefined,
      .idx = 0
    };
  }

  fn at(self: *Parser, offset: u32) *Token{
    return &self.tokens[(self.idx + offset) & 3];
  }

  fn current(self: *Parser) *Token{
    return self.at(0);
  }

  fn current_kind(self: *Parser) TokenKind{
    return self.current().kind;
  }

  fn advance(self: *Parser) void{
    while(true){
      const token = self.lexer.next();
      switch(token.kind){
        .Whitespace, .Comment, .Doc => continue,
        else => {
          self.tokens[self.idx & 3] = token;
          break;
        }
      }
    }

    self.idx += 1;
  }

  fn parse(self: *Parser) !*ast.Expr{
    const lhs = try self.parse_expr();
    return lhs;
  }

  fn parse_expr(self: *Parser) !*ast.Expr{
    const lhs = try self.parse_primitive();

    //switch(self.current_kind()){
    //  .Plus => {

    //  }
    //}

    return lhs;
  }

  fn parse_primitive(self: *Parser) !*ast.Expr{
    const expr = try self.allocator.create(ast.Expr);

    switch(self.current_kind()){
      .Number => {
        self.advance();
        expr.* = ast.Expr{
          .lit = ast.Lit{
            .int = 9
          }
        };
      },
      else => {}
    }

    return expr;
  }
};

pub fn main() !void {
  const source = "let a = 9 - 1 * hello";

  var arena: std.heap.ArenaAllocator = .init(std.heap.page_allocator);
  defer arena.deinit();
  const allocator = arena.allocator();

  var lexer = Lexer.new(@ptrCast(source));
  var parser = Parser.new(&lexer, allocator);

  _ = try parser.parse();

  while(true){
    const token = lexer.next();
    std.debug.print("All your {d} are belong to us.\n", .{token.kind});
    if(token.kind == TokenKind.Error){
      std.debug.print("Error.\n", .{});
      break;
    }

    if(token.kind == TokenKind.End){
      std.debug.print("End reached.\n", .{});
      break;
    }
  }
  try tut.bufferedPrint();
}

test "lexer test" {
  const source = "let a = 9 - 1 * hello";

  var lexer = Lexer.new(@ptrCast(source));

  while(true){
    const token = lexer.next();
    std.debug.print("All your {d} are belong to us.\n", .{token.kind});
    if(token.kind == TokenKind.Error){
      std.debug.print("Error.\n", .{});
      break;
    }

    if(token.kind == TokenKind.End){
      std.debug.print("End reached.\n", .{});
      break;
    }
  }
}

test "simple test" {
  const gpa = std.testing.allocator;
  var list: std.ArrayList(i32) = .empty;
  defer list.deinit(gpa); // Try commenting this out and see if zig detects the memory leak!
    try list.append(gpa, 42);
  try std.testing.expectEqual(@as(i32, 42), list.pop());
}

test "fuzz example" {
  const Context = struct {
    fn testOne(context: @This(), input: []const u8) anyerror!void {
      _ = context;
      // Try passing `--fuzz` to `zig build test` and see if it manages to fail this test case!
            try std.testing.expect(!std.mem.eql(u8, "canyoufindme", input));
    }
  };
  try std.testing.fuzz(Context{}, Context.testOne, .{});
}
