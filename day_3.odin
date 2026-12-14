package advent

import "core:fmt"
import "core:os"
import "core:strings"


find_squares :: proc() {
	file, err := os.read_entire_file_from_path("input_trees.md", context.allocator)
	if err != nil {
		panic("file not found")
	}
	defer delete(file, context.allocator)

	lenght := 141

	rows := make([dynamic]string, 0, lenght)
	defer delete(rows)
	
	it := string(file)
	for line in strings.split_lines_iterator(&it) {
    	append(&rows, line)
	}

	amount := 0
	for row in 0..<lenght {
		for col in 0..<lenght-1 {
			if rows[row][col] == '#' {
				rem_row := lenght - row
				rem_col := lenght - col
				num := min(rem_col, rem_row)
				for off in 1..<num {
					if (rows[row][col] == rows[row][col+off]) && (rows[row][col+off] == rows[row+off][col]) && (rows[row+off][col] == rows[row+off][col+off]){
						amount += 1
					}
				}
			}
		}
	}
	fmt.println(amount)
}