


cnr



compiler network router

translate between different representations.


ideas

* source code
  * old languages to transpile them into new/old source code or just make modern optimizations.
    * cobol
    * turbo pascal
  * different formats (data, inits and code is interleaved)
    * .elf (unix/linux/windows)
    * .bin (microcontrollers)
  * some IR
    * MLIR
    * LLVM

* input and output of transformation is length of bytes and the bytes itself

what it schould not be:
anoter IR like llvm or MLIR to store just a representaion

examples:

normal pipeline to compile c++

multiple cpp files which are compiled in one compilation unit.


a process must process more than one input
approaching normal pc programs.. maybe idea already exsists?

the router solution schould automatic find a route to a target using compilers
schould be more like lego install a module ...



------------
cpp sourc                         compilation object  
cpp1         -->  cppComp   -->   elf                    -|     
cpp2         -->  cppComp   -->   elf                    -| 
cpp3         -->  cppComp   -->   elf                    -->  cppComp   -->    
------------


**** my language
i want a language that can make the following equalities resolve

```rust
let a, b = 3 * b + a, a
```

functions like this

```rust
let a = fn a [: a_arg_ty][, more args] [-> ret_ty] {
  
}

```

maybe extending the parser like a macro mechanism

i want extensions like regexpr and sql without using string notations capable fo using highlighting

```rust
let regexpr_or: Rule = rule regexpr_or '|' regexpr_and
let regexpr_and: Rule = rule regexpr_or | regexpr_or '&' regexpr_and

//how to saw what to highlight how
//Color.keyword, Color.field, Color.sign or Color.rgb(233, 22, 83)
//is the return of a rule a normal datatype??
let regexpr: Rule = rule -> RegExpr[regexpr_and]{
  
} 

let a_regexpr = regexpr a+[a-z]+?


let if = ru

```


what not works is

```
a:
let b = import("b");
b.kw 1 2 3;
let kw = rule int int int;


b:
let a = import "a"
a.kw (1, 2, 3)
let kw = rule int int int
```


like zig files schould be handled as struct or module?
in zig it is a struct, fiels are global variables, sounds good?

zig imports are nice
```zig
//uhh nice, not loosing dependencs as in rust when using use std.xy!!
const c = @import("testing/xy");

fn main() -> int{
  return c.func(1, 2);
}
```


why so many languages are out there??

differences

* garbarge collected
  * no memory bug (except memory leak filing global contaiers without removing items agein)
* static or heap allocated.
  * fast but error prune.



bit problem i want to solve

different programmers have different preferneces

```rust

fn a_function() -> Result{

}

fn aFunction() -> Result{

}

fn aFunction() -> Result
{

}

etc.
```

problem, inlining, indentation problems if commiting without formatting.
ugly commits ...

user has to adapt to style of programming language because it is connected

i want someting based on ast to that no matter how to fomat the difference are only in the different builtup of the tree

problems
  save format is also a binary
  special editors are needed

adventages:
  small source code footpring
  no parsing needed -> faster compilation
  nicer commits, no more reformatting
  user preferences for indentations

questions
  also possible to have camel_case and PascalCase as preference
  sometimes it is not unique like ABCBox or IPProtocol and ip_protocol
  symbols therefore requires different format that would invalite the argument itself.

  ip,protocol -> IpProtocol
  ip,protocol -> IPProtocol

  IPenetration -> ip,enetration or i,penetration?

  everyone have to use lowercase, and based on location like indentation case is solved? i guess yeah....
  binary representation therefore also uses underscore?
  what if underscores are required to be fixxed like r#c__extern_syscall

  what is any wants wo use a different language??
  uff no time for that i guess, i mean, where is using other language than english?

  a table is for upper case version is required

  ip -> IP
  test -> Test

  what if one preferes functions like AFunction and the other preferes a_function and one other A_function,
  there must be a limit that the user prefers, otherwise each user would have their own preference.
  
  in editor the prefered is displayed and if cliced the position is restored in lower case notation?  

  a symbol is always stored lowercase therefore?
  problematic are approximations 
  like ip
  maybe like this   a symbol contains multiple words. 
    fn(words) -> {
  
    } 




