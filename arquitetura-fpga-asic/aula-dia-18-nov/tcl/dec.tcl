proc decrementar {x {passo 1}} {
	return	[expr {$x - $passo}]
}

puts [decrementar 10]

puts [decrementar 10 2]
