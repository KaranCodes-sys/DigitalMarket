package prompt

import "strings"

var festivalContext = map[string]string{
	"diwali":           "warm golden lighting, marigolds and diyas, festive sparkle",
	"holi":             "vibrant color powder splash, celebratory Indian street vibe",
	"independence day": "tricolor accents, patriotic texture, clean premium layout",
	"luxury":           "high-end studio lighting, premium textures, elegant typography",
	"minimalist":       "airy composition, muted palette, modern clean framing",
}

func BuildMasterPrompt(brandName, festival string) string {
	festivalKey := strings.ToLower(strings.TrimSpace(festival))
	context, ok := festivalContext[festivalKey]
	if !ok {
		context = "balanced lighting, professional product-first composition"
	}

	return "Create a premium ad-ready product visual for brand \"" + brandName +
		"\" for Indian audiences, with " + context +
		", photoreal output, high detail, no watermark, mobile-feed optimized."
}
