package main

import "fmt"

/*
Outside multiline
comment
*/

func getPayload() string {
	return `package main

import "fmt"

/*
Outside multiline
comment
*/

func getPayload() string {
	return %[1]c%[2]s%[1]c
}

func main() {
	// Inside inline comment
	payload := getPayload()
	fmt.Printf(payload, 96, payload)
}
`
}

func main() {
	// Inside inline comment
	payload := getPayload()
	fmt.Printf(payload, 96, payload)
}
