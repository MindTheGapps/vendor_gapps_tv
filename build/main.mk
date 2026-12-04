# build paths
TOPDIR := .
BUILD_SYSTEM := $(TOPDIR)/build
BUILD_GAPPS := $(BUILD_SYSTEM)/gapps.sh
OUTDIR := $(TOPDIR)/out
LOG_BUILD := /tmp/gapps_tv_log

distclean:
	@rm -fr $(OUTDIR)
	@echo "Output removed! Ready for a clean build"

gapps_tv_arm:
	@echo "Compiling Android TV GApps with GMS launcher for arm..."
	@bash $(BUILD_GAPPS) arm full 2>&1

gapps_tv_arm64:
	@echo "Compiling Android TV GApps with GMS launcher for arm64..."
	@bash $(BUILD_GAPPS) arm64 full 2>&1

gapps_tv_arm_minimal:
	@echo "Compiling Android TV GApps without GMS Launcher for arm..."
	@bash $(BUILD_GAPPS) arm minimal 2>&1

gapps_tv_arm64_minimal:
	@echo "Compiling Android TV GApps without GMS Launcher for arm64..."
	@bash $(BUILD_GAPPS) arm64 minimal 2>&1

gapps_tv_arm_gtv:
	@echo "Compiling Google TV GApps for arm..."
	@bash $(BUILD_GAPPS) arm gtv 2>&1

gapps_tv_arm64_gtv:
	@echo "Compiling Google TV GApps for arm64..."
	@bash $(BUILD_GAPPS) arm64 gtv 2>&1
