package main

import (
	"log"
	"net/http"

	"brandvibe/backend/internal/config"
	"brandvibe/backend/internal/handlers"
	"brandvibe/backend/internal/middleware"
	"brandvibe/backend/internal/storage"
)

func main() {
	cfg, err := config.Load()
	if err != nil {
		log.Fatalf("failed to load config: %v", err)
	}

	mux := http.NewServeMux()
	generateHandler := handlers.NewGenerateHandler(cfg, storage.NoopMetadataStore{})
	mux.Handle("/generate", middleware.OAuth2Required(generateHandler))
	mux.HandleFunc("/healthz", func(w http.ResponseWriter, _ *http.Request) {
		w.WriteHeader(http.StatusOK)
		_, _ = w.Write([]byte("ok"))
	})

	addr := ":" + cfg.Port
	log.Printf("API running on %s (region: %s)", addr, cfg.AWSRegion)
	if err := http.ListenAndServe(addr, mux); err != nil {
		log.Fatal(err)
	}
}
