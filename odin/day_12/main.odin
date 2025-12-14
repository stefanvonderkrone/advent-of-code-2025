package main

import "../iterator"
import "core:bufio"
import "core:fmt"
import "core:io"
import "core:math"
import "core:math/linalg"
import "core:os"
import "core:slice"
import "core:sort"
import "core:strconv"
import "core:strings"

INPUT_TEST :: "input_test.txt"
INPUT_01 :: "input_01.txt"

main :: proc() {
	filename :: INPUT_01
	file_handle, err_handle := os.open(filename)
	if err_handle != nil {
		fmt.eprintln(err_handle)

	}
	defer os.close(file_handle)

	stream := os.stream_from_handle(file_handle)
	it: iterator.Iterator
	iterator.iterator_init(&it, &stream)

	puzzles: [dynamic]Puzzle

	for {
		str, ok := iterator.iterator_read(&it, '\n')

		if !ok {
			break
		}

		// ignore all blocks
		if len(str) <= 3 {
			continue
		}

		puzzle := parse_puzzle(str)
		append(&puzzles, puzzle)
		fmt.printfln("%v", puzzle)
	}

	run_01(puzzles[:])
}

run_01 :: proc(puzzles: []Puzzle) {
	total := 0
	for p in puzzles {
		if (f32(p.x) / 3) * (f32(p.y) / 3) >= f32(sum(p.counts)) {
			total += 1
		}
	}

	fmt.printfln("total: %i", total)
}

sum :: proc(xs: []int) -> int {
	sum := 0
	for x in xs {
		sum += x
	}
	return sum
}

parse_puzzle :: proc(str: string) -> Puzzle {
	coords_counts := strings.split(str, ": ")

	coords := strings.split(coords_counts[0], "x")
	x, _ := strconv.parse_int(coords[0])
	y, _ := strconv.parse_int(coords[1])

	counts_splits := strings.split(coords_counts[1], " ")
	counts: [dynamic]int
	for c in counts_splits {
		count, _ := strconv.parse_int(c)
		append(&counts, count)
	}

	puzzle := Puzzle{x, y, counts[:]}

	return puzzle
}

Puzzle :: struct {
	x, y:   int,
	counts: []int,
}
