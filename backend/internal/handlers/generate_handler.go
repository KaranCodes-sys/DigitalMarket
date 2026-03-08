package handlers

import (
	"encoding/json"
	"net/http"

	"brandvibe/backend/internal/config"
	"brandvibe/backend/internal/models"
	"brandvibe/backend/internal/prompt"
	"brandvibe/backend/internal/storage"
	cryptopkg "brandvibe/backend/pkg/crypto"
)

type GenerateHandler struct {
	cfg   *config.Config
	store storage.MetadataStore
}

func NewGenerateHandler(cfg *config.Config, store storage.MetadataStore) *GenerateHandler {
	return &GenerateHandler{cfg: cfg, store: store}
}

func (h *GenerateHandler) ServeHTTP(w http.ResponseWriter, r *http.Request) {
	if r.Method != http.MethodPost {
		http.Error(w, "method not allowed", http.StatusMethodNotAllowed)
		return
	}

	var req models.GenerateRequest
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		http.Error(w, "invalid request", http.StatusBadRequest)
		return
	}

	masterPrompt := prompt.BuildMasterPrompt(req.BrandName, req.FestivalSelection)

	encrypted, err := cryptopkg.EncryptAES256([]byte(h.cfg.EncryptionSecret), req.ProductImageURL)
	if err != nil {
		http.Error(w, "failed to encrypt metadata", http.StatusInternalServerError)
		return
	}

	if err := h.store.SaveEncryptedMetadata(r.Context(), encrypted); err != nil {
		http.Error(w, "failed to save metadata", http.StatusInternalServerError)
		return
	}

	resp := models.GenerateResponse{
		Prompt:         masterPrompt,
		ProviderRegion: h.cfg.AWSRegion,
		Provider:       h.cfg.AIProvider,
		Status:         "queued",
	}

	w.Header().Set("Content-Type", "application/json")
	_ = json.NewEncoder(w).Encode(resp)
}
