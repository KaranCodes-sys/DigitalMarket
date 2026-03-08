package storage

import "context"

type MetadataStore interface {
	SaveEncryptedMetadata(ctx context.Context, encryptedPayload string) error
}

type NoopMetadataStore struct{}

func (NoopMetadataStore) SaveEncryptedMetadata(_ context.Context, _ string) error {
	return nil
}
