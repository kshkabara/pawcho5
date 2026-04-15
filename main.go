package main

import (
	"fmt"
	"net"
	"net/http"
	"os"
)

var VERSION = ""

func handler(w http.ResponseWriter, r *http.Request) {
	hostname, _ := os.Hostname()
	addrs, _ := net.InterfaceAddrs()
	var ip string
	for _, a := range addrs {
		if ipnet, ok := a.(*net.IPNet); ok && !ipnet.IP.IsLoopback() {
			if ipnet.IP.To4() != nil {
				ip = ipnet.IP.String()
			}
		}
	}

	fmt.Fprintf(w, "<p>Wersja: %s</p>", VERSION)
	fmt.Fprintf(w, "<p>Hostname: %s</p>", hostname)
	fmt.Fprintf(w, "<p>IP Serwera: %s</p>", ip)
}

func main() {
	http.HandleFunc("/", handler)
	fmt.Println("Serwer uruchomiony na porcie 8080...")
	http.ListenAndServe(":8080", nil)
}


