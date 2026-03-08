package config

import (
	"fmt"
	"os"
)

type Config struct {
	Port             string
	AIProvider       string
	AIAPIKey         string
	AWSRegion        string
	DatabaseURL      string
	OAuthIssuerURL   string
	OAuthAudience    string
	EncryptionSecret string
}

func Load() (*Config, error) {
	cfg := &Config{
		Port:             getEnv("PORT", "8080"),
		AIProvider:       getEnv("AI_PROVIDER", "sdxl"),
		AIAPIKey:         os.Getenv("AI_API_KEY"),
		AWSRegion:        getEnv("AWS_REGION", "ap-south-1"),
		DatabaseURL:      os.Getenv("DATABASE_URL"),
		OAuthIssuerURL:   os.Getenv("OAUTH_ISSUER_URL"),
		OAuthAudience:    os.Getenv("OAUTH_AUDIENCE"),
		EncryptionSecret: os.Getenv("ENCRYPTION_SECRET"),
	}

	if cfg.AIAPIKey == "" {
		return nil, fmt.Errorf("AI_API_KEY is required")
	}
	if cfg.EncryptionSecret == "" {
		return nil, fmt.Errorf("ENCRYPTION_SECRET is required")
	}

	return cfg, nil
}

func getEnv(key, fallback string) string {
	value := os.Getenv(key)
	if value == "" {
		return fallback
	}
	return value
}
