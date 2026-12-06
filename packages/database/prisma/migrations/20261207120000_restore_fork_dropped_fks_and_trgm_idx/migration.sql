-- Fork-only: restore what fork migration 20260911083741 dropped.
--
-- That migration came from `prisma migrate dev`, which drops foreign keys
-- that upstream adds in raw SQL and keeps out of schema.prisma. Upstream
-- relies on all six objects below. Definitions are copied from the upstream
-- migrations that first created them; every statement is a no-op when the
-- object already exists.

DO $$
BEGIN
  -- 20260525131507_bookingasset_kit_discriminator
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'BookingAsset_assetKitId_fkey') THEN
    ALTER TABLE "BookingAsset"
      ADD CONSTRAINT "BookingAsset_assetKitId_fkey"
      FOREIGN KEY ("assetKitId") REFERENCES "AssetKit"("id")
      ON DELETE SET NULL ON UPDATE CASCADE;
  END IF;

  -- 20260527150000_consumptionlog_bookingasset_attribution
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'ConsumptionLog_bookingAssetId_fkey') THEN
    ALTER TABLE "ConsumptionLog"
      ADD CONSTRAINT "ConsumptionLog_bookingAssetId_fkey"
      FOREIGN KEY ("bookingAssetId") REFERENCES "BookingAsset"("id")
      ON DELETE SET NULL ON UPDATE CASCADE;
  END IF;

  -- 20260805120000_bookingasset_source_kit_provenance
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'BookingAsset_sourceKitId_fkey') THEN
    ALTER TABLE "BookingAsset"
      ADD CONSTRAINT "BookingAsset_sourceKitId_fkey"
      FOREIGN KEY ("sourceKitId") REFERENCES "Kit"("id")
      ON DELETE SET NULL ON UPDATE CASCADE;
  END IF;

  -- 20260810120000_add_booking_asset_model_request_provenance
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'BookingAsset_bookingModelRequestId_fkey') THEN
    ALTER TABLE "BookingAsset"
      ADD CONSTRAINT "BookingAsset_bookingModelRequestId_fkey"
      FOREIGN KEY ("bookingModelRequestId") REFERENCES "BookingModelRequest"("id")
      ON DELETE SET NULL ON UPDATE CASCADE;
  END IF;
END $$;

-- 20260617091901_add_location_description_address_trgm_idx
CREATE INDEX IF NOT EXISTS "Location_description_trgm_idx"
  ON public."Location" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Location_address_trgm_idx"
  ON public."Location" USING gin (address gin_trgm_ops);
