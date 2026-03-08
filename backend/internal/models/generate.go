package models

type GenerateRequest struct {
	BrandName         string `json:"brand_name"`
	FestivalSelection string `json:"festival_selection"`
	ProductImageURL   string `json:"product_image_url"`
}

type GenerateResponse struct {
	Prompt         string `json:"prompt"`
	ProviderRegion string `json:"provider_region"`
	Provider       string `json:"provider"`
	Status         string `json:"status"`
}
