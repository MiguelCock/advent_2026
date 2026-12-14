package advent

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

Entry :: struct {
	num:  int,
	quan: int,
}

load_data :: proc() -> [dynamic]Entry {
	file, err := os.read_entire_file_from_path("input.md", context.allocator)
	if err != nil {
		panic("file not found")
	}
	defer delete(file, context.allocator)

	m := make(map[string]int)
	defer delete(m)

	it := string(file)
	for line in strings.split_lines_iterator(&it) {
		m[line] += 1
	}
	
	entries := make([dynamic]Entry, 0, len(m))
	//defer delete(entries)

	for num, quan in m {
		res, ok := strconv.parse_int(num)
		if !ok {
			continue
		}
		append(&entries, Entry{num = res, quan = quan})
	}
	
	return entries
}

great :: proc(entries: [dynamic]Entry) {
	slice.sort_by(entries[:], proc(a, b: Entry) -> bool {
		if a.quan != b.quan {
			return a.quan > b.quan
		}
		return a.num > b.num
	})
	fmt.println("most common ones:")
	print_top3(entries[:])
}

less :: proc(entries: [dynamic]Entry) {
	slice.sort_by(entries[:], proc(a, b: Entry) -> bool {
		if a.quan != b.quan {
			return a.quan < b.quan
		}
		return a.num < b.num
	})
	fmt.println("least common ones:")
	print_top3(entries[:])
}

print_top3 :: proc(entries: []Entry) {
	product := 1
	for i := 0; i < 3 && i < len(entries); i += 1 {
		fmt.println(entries[i].num, entries[i].quan)
		product *= entries[i].num
	}
	fmt.println(product)
}
