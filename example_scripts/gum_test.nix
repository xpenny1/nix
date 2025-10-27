#!/usr/bin/env nix-shell
#! nix-shell -i elvish --pure
#! nix-shell -p elvish gum bc

var function = (gum choose sin cos)
var x = (gum input)

#var bc_function
#if (==s $function sin) {
#  set bc_function = s
#} else {
#  set bc_function = c
#}
var bc_function = (
  if (==s $function sin) {
    put s
  } else {
    put c
  }
)

echo $function"("$x") = "(echo $bc_function"("$x")" | bc -l) 
