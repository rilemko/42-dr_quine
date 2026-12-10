package main

import (
	"fmt"
	"os"
)

const FTARGET = "Grace_kid.go"
const FPFLAGS = 0644
const PAYLOAD = `package main

import (
	"fmt"
	"os"
)

const FTARGET = "%[2]s"
const FPFLAGS = 0%[3]o
const PAYLOAD = %[1]c%[4]s%[1]c

/* Comment */

func main() {
	os.WriteFile(FTARGET, fmt.Appendf(nil, PAYLOAD, 96, FTARGET, FPFLAGS, PAYLOAD), FPFLAGS)
}
`

/* Comment */

func main() {
	os.WriteFile(FTARGET, fmt.Appendf(nil, PAYLOAD, 96, FTARGET, FPFLAGS, PAYLOAD), FPFLAGS)
}
