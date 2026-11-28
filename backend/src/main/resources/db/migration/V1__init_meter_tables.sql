CREATE TABLE meter_asset (
    id BIGSERIAL PRIMARY KEY,
    asset_code VARCHAR(64) NOT NULL UNIQUE,
    name VARCHAR(128) NOT NULL,
    meter_type VARCHAR(32) NOT NULL,
    status VARCHAR(32) NOT NULL DEFAULT 'ACTIVE',
    location VARCHAR(255),
    owner_org_id BIGINT,
    manufacturer VARCHAR(128),
    model VARCHAR(128),
    serial_no VARCHAR(128),
    measure_range VARCHAR(128),
    accuracy_class VARCHAR(32),
    install_date DATE,
    next_verification_date DATE,
    source_system VARCHAR(32) NOT NULL DEFAULT 'MANUAL',
    version BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_meter_asset_type ON meter_asset(meter_type);
CREATE INDEX idx_meter_asset_org ON meter_asset(owner_org_id);
CREATE INDEX idx_meter_asset_verification ON meter_asset(next_verification_date);

CREATE TABLE meter_reading (
    id BIGSERIAL PRIMARY KEY,
    meter_asset_id BIGINT NOT NOT NULL REFERENCES meter_asset(id),
    reading_value NUMERIC(20,6) NOT NULL,
    reading_time TIMESTAMP NOT NULL,
    source VARCHAR(32) NOT NULL,
    source_record_id VARCHAR(128),
    quality VARCHAR(32) NOT NULL DEFAULT 'VALID',
    remark VARCHAR(500),
    created_by VARCHAR(64),
    created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE UNIQUE INDEX uk_meter_reading_source
    ON meter_reading(meter_asset_id, source, source_record_id)
    WHERE source_record_id IS NOT NULL;
CREATE INDEX idx_meter_reading_time ON meter_reading(reading_time);
