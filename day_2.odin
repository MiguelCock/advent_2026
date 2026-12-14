package advent

import "core:fmt"
import "core:os"

robots_chain :: proc() {
	file, err := os.read_entire_file_from_path("input_robot.md", context.allocator)
	if err != nil {
		panic("file not found")
	}
	defer delete(file, context.allocator)

	curr_state: byte = 'r'
	distance1 := 0
	for next_state in file {
		d := dist(curr_state, next_state)
		distance1 += d
		curr_state = next_state
	}

	fmt.println("first: ", distance1)

	distance2 := optimise_dist(file)
	fmt.println("second: ", distance2)
}

dist :: proc(curr_state, next_state: byte) -> int {
	if curr_state == next_state {
		return 6
	}

	list := []byte{'r', 'o', 'y', 'g', 'b', 'v'}
	pos_curr := 0
	pos_next := 0

	for char, i in list {
		if char == next_state {
			pos_next = i
		}
		if char == curr_state {
			pos_curr = i
		}
	}

	diff := pos_next - pos_curr

	if diff < 0 {
		return diff + 6
	}

	return diff
}


optimise_dist :: proc(data: []byte) -> int {
	//				{'r', 	'o', 	'y', 	'g', 	'b', 	'v'}
	amount := []int	{0, 	0, 		0, 		0, 		0, 		0}
	for char in data {
		if char == 'r' {
			amount[0] += 1
		}
		if char == 'o' {
			amount[1] += 1
		}
		if char == 'y' {
			amount[2] += 1
		}
		if char == 'g' {
			amount[3] += 1
		}
		if char == 'b' {
			amount[4] += 1
		}
		if char == 'v' {
			amount[5] += 1
		}
	}

	result := 0
	for i in amount {
		result += i * 6
	}

	result -= 5

	return result
}
