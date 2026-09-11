-- DropForeignKey
ALTER TABLE "BookingAsset" DROP CONSTRAINT "BookingAsset_assetKitId_fkey";

-- DropForeignKey
ALTER TABLE "BookingAsset" DROP CONSTRAINT "BookingAsset_bookingModelRequestId_fkey";

-- DropForeignKey
ALTER TABLE "BookingAsset" DROP CONSTRAINT "BookingAsset_sourceKitId_fkey";

-- DropForeignKey
ALTER TABLE "ConsumptionLog" DROP CONSTRAINT "ConsumptionLog_bookingAssetId_fkey";

-- DropIndex
DROP INDEX "Location_address_trgm_idx";

-- DropIndex
DROP INDEX "Location_description_trgm_idx";
