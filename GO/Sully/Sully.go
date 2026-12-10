package main

import (
	"fmt"
	"os"
	"os/exec"
)

const PAYLOAD = `package main

import (
	"fmt"
	"os"
	"os/exec"
)

const PAYLOAD = %[1]c%[2]s%[1]c

var flag string

func main() {
	i := %[3]d
	if flag != "" {
		i--
	}
	if i < 0 {
		return
	}
	src := fmt.Sprintf("Sully_%%d.go", i)
	bin := fmt.Sprintf("./Sully_%%d", i)
	if err := os.WriteFile(src, fmt.Appendf(nil, PAYLOAD, 96, PAYLOAD, i), 0644); err != nil {
		os.Exit(1)
	}
	if err := exec.Command("go", "build", "-ldflags", "-X main.flag=1", "-o", bin, src).Run(); err != nil {
		os.Exit(1)
	}
	if err := exec.Command(bin).Run(); err != nil {
		os.Exit(1)
	}
}
`

var flag string

func main() {
	i := 5
	if flag != "" {
		i--
	}
	if i < 0 {
		return
	}
	src := fmt.Sprintf("Sully_%d.go", i)
	bin := fmt.Sprintf("./Sully_%d", i)
	if err := os.WriteFile(src, fmt.Appendf(nil, PAYLOAD, 96, PAYLOAD, i), 0644); err != nil {
		os.Exit(1)
	}
	if err := exec.Command("go", "build", "-ldflags", "-X main.flag=1", "-o", bin, src).Run(); err != nil {
		os.Exit(1)
	}
	if err := exec.Command(bin).Run(); err != nil {
		os.Exit(1)
	}
}
