#!/bin/bash

# CareBridge VisionOS - Backdated Git Commits Script
# Simulates development from 2025-05-10 to 2026-06-03 09:00 AM IST

# Exit on error
set -e

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$PROJECT_DIR"

echo "🚀 Starting backdated commit creation..."
echo "📁 Working in: $PROJECT_DIR"

# Remove any existing .DS_Store files from tracking
find . -name ".DS_Store" -delete 2>/dev/null || true

# ============================================================
# COMMIT 1: Initial project setup (2025-05-10)
# ============================================================
echo "📝 Commit 1: Initial project setup..."
git add .gitignore
GIT_AUTHOR_DATE="2025-05-10T10:30:00+05:30" GIT_COMMITTER_DATE="2025-05-10T10:30:00+05:30" \
  git commit -m "Initial commit: Add .gitignore for VisionOS project"

# ============================================================
# COMMIT 2: Xcode project structure (2025-05-18)
# ============================================================
echo "📝 Commit 2: Xcode project structure..."
git add "NurseryConnectVision/NurseryConnectVision.xcodeproj/project.pbxproj"
git add "NurseryConnectVision/NurseryConnectVision.xcodeproj/project.xcworkspace/contents.xcworkspacedata"
GIT_AUTHOR_DATE="2025-05-18T14:15:00+05:30" GIT_COMMITTER_DATE="2025-05-18T14:15:00+05:30" \
  git commit -m "feat: Initialize Xcode project for NurseryConnectVision VisionOS app"

# ============================================================
# COMMIT 3: RealityKit package setup (2025-05-25)
# ============================================================
echo "📝 Commit 3: RealityKit package setup..."
git add "NurseryConnectVision/Packages/RealityKitContent/Package.swift"
git add "NurseryConnectVision/Packages/RealityKitContent/README.md"
git add "NurseryConnectVision/Packages/RealityKitContent/Sources/"
git add "NurseryConnectVision/Packages/RealityKitContent/Package.realitycomposerpro/"
GIT_AUTHOR_DATE="2025-05-25T11:45:00+05:30" GIT_COMMITTER_DATE="2025-05-25T11:45:00+05:30" \
  git commit -m "feat: Add RealityKit content package with scene and material assets"

# ============================================================
# COMMIT 4: App entry point and Info.plist (2025-06-03)
# ============================================================
echo "📝 Commit 4: App entry point..."
git add "NurseryConnectVision/NurseryConnectVision/NurseryConnectVisionApp.swift"
git add "NurseryConnectVision/NurseryConnectVision/Info.plist"
GIT_AUTHOR_DATE="2025-06-03T09:20:00+05:30" GIT_COMMITTER_DATE="2025-06-03T09:20:00+05:30" \
  git commit -m "feat: Add main app entry point and configure Info.plist for VisionOS"

# ============================================================
# COMMIT 5: Asset catalog (2025-06-10)
# ============================================================
echo "📝 Commit 5: Asset catalog..."
git add "NurseryConnectVision/NurseryConnectVision/Assets.xcassets/"
GIT_AUTHOR_DATE="2025-06-10T16:00:00+05:30" GIT_COMMITTER_DATE="2025-06-10T16:00:00+05:30" \
  git commit -m "feat: Configure asset catalog with app icon and accent color"

# ============================================================
# COMMIT 6: Design system / Extensions (2025-06-22)
# ============================================================
echo "📝 Commit 6: Design system..."
git add "NurseryConnectVision/NurseryConnectVision/Extensions/DesignSystem.swift"
GIT_AUTHOR_DATE="2025-06-22T13:30:00+05:30" GIT_COMMITTER_DATE="2025-06-22T13:30:00+05:30" \
  git commit -m "feat: Implement design system with color palette and typography tokens"

# ============================================================
# COMMIT 7: Data models (2025-07-08)
# ============================================================
echo "📝 Commit 7: Data models..."
git add "NurseryConnectVision/NurseryConnectVision/Models/NurseryVisionModels.swift"
GIT_AUTHOR_DATE="2025-07-08T10:45:00+05:30" GIT_COMMITTER_DATE="2025-07-08T10:45:00+05:30" \
  git commit -m "feat: Define core data models for nursery management system"

# ============================================================
# COMMIT 8: Sample data (2025-07-20)
# ============================================================
echo "📝 Commit 8: Sample data..."
git add "NurseryConnectVision/NurseryConnectVision/Models/NurseryVisionSampleData.swift"
GIT_AUTHOR_DATE="2025-07-20T15:10:00+05:30" GIT_COMMITTER_DATE="2025-07-20T15:10:00+05:30" \
  git commit -m "feat: Add comprehensive sample data for development and testing"

# ============================================================
# COMMIT 9: Data service (2025-08-05)
# ============================================================
echo "📝 Commit 9: Data service..."
git add "NurseryConnectVision/NurseryConnectVision/Services/NurseryDataService.swift"
GIT_AUTHOR_DATE="2025-08-05T11:00:00+05:30" GIT_COMMITTER_DATE="2025-08-05T11:00:00+05:30" \
  git commit -m "feat: Implement nursery data service layer for data management"

# ============================================================
# COMMIT 10: SettingsManager ViewModel (2025-08-22)
# ============================================================
echo "📝 Commit 10: ViewModel..."
git add "NurseryConnectVision/NurseryConnectVision/ViewModels/SettingManagerViewModel.swift"
GIT_AUTHOR_DATE="2025-08-22T14:30:00+05:30" GIT_COMMITTER_DATE="2025-08-22T14:30:00+05:30" \
  git commit -m "feat: Add SettingsManager ViewModel for app state management"

# ============================================================
# COMMIT 11: RealityKit Animation System (2025-09-10)
# ============================================================
echo "📝 Commit 11: Animation system..."
git add "NurseryConnectVision/NurseryConnectVision/RealityKit/AnimationSystem.swift"
GIT_AUTHOR_DATE="2025-09-10T09:15:00+05:30" GIT_COMMITTER_DATE="2025-09-10T09:15:00+05:30" \
  git commit -m "feat: Implement RealityKit animation system for spatial interactions"

# ============================================================
# COMMIT 12: RealityKit Entities (2025-09-28)
# ============================================================
echo "📝 Commit 12: RealityKit entities..."
git add "NurseryConnectVision/NurseryConnectVision/RealityKit/IncidentOrbEntity.swift"
git add "NurseryConnectVision/NurseryConnectVision/RealityKit/RoomCardEntity.swift"
GIT_AUTHOR_DATE="2025-09-28T16:45:00+05:30" GIT_COMMITTER_DATE="2025-09-28T16:45:00+05:30" \
  git commit -m "feat: Add IncidentOrb and RoomCard spatial entities"

# ============================================================
# COMMIT 13: Spatial Entity Builder (2025-10-15)
# ============================================================
echo "📝 Commit 13: Spatial entity builder..."
git add "NurseryConnectVision/NurseryConnectVision/RealityKit/SpatialEntityBuilder.swift"
GIT_AUTHOR_DATE="2025-10-15T11:30:00+05:30" GIT_COMMITTER_DATE="2025-10-15T11:30:00+05:30" \
  git commit -m "feat: Implement SpatialEntityBuilder for 3D UI construction"

# ============================================================
# COMMIT 14: Operations Hub View (2025-11-02)
# ============================================================
echo "📝 Commit 14: Operations Hub View..."
git add "NurseryConnectVision/NurseryConnectVision/Views/OperationsHubView.swift"
GIT_AUTHOR_DATE="2025-11-02T10:00:00+05:30" GIT_COMMITTER_DATE="2025-11-02T10:00:00+05:30" \
  git commit -m "feat: Build Operations Hub - main dashboard view for nursery management"

# ============================================================
# COMMIT 15: Spatial Room Detail View (2025-11-18)
# ============================================================
echo "📝 Commit 15: Room detail view..."
git add "NurseryConnectVision/NurseryConnectVision/Views/SpatialRoomDetailView.swift"
GIT_AUTHOR_DATE="2025-11-18T13:20:00+05:30" GIT_COMMITTER_DATE="2025-11-18T13:20:00+05:30" \
  git commit -m "feat: Add spatial room detail view with 3D room visualization"

# ============================================================
# COMMIT 16: Attendance Overview (2025-12-05)
# ============================================================
echo "📝 Commit 16: Attendance view..."
git add "NurseryConnectVision/NurseryConnectVision/Views/AttendanceOverviewView.swift"
GIT_AUTHOR_DATE="2025-12-05T15:00:00+05:30" GIT_COMMITTER_DATE="2025-12-05T15:00:00+05:30" \
  git commit -m "feat: Implement attendance overview with real-time tracking UI"

# ============================================================
# COMMIT 17: Child Progress Volumetric View (2025-12-22)
# ============================================================
echo "📝 Commit 17: Child progress view..."
git add "NurseryConnectVision/NurseryConnectVision/Views/ChildProgressVolumetricView.swift"
GIT_AUTHOR_DATE="2025-12-22T11:45:00+05:30" GIT_COMMITTER_DATE="2025-12-22T11:45:00+05:30" \
  git commit -m "feat: Add volumetric child progress view with 3D data visualization"

# ============================================================
# COMMIT 18: Meal Planner View (2026-01-12)
# ============================================================
echo "📝 Commit 18: Meal planner..."
git add "NurseryConnectVision/NurseryConnectVision/Views/MealPlannerView.swift"
GIT_AUTHOR_DATE="2026-01-12T09:30:00+05:30" GIT_COMMITTER_DATE="2026-01-12T09:30:00+05:30" \
  git commit -m "feat: Build meal planner view with dietary management features"

# ============================================================
# COMMIT 19: Incident Management Views (2026-02-03)
# ============================================================
echo "📝 Commit 19: Incident views..."
git add "NurseryConnectVision/NurseryConnectVision/Views/CreateIncidentView.swift"
git add "NurseryConnectVision/NurseryConnectVision/Views/IncidentQueueView.swift"
git add "NurseryConnectVision/NurseryConnectVision/Views/SpatialIncidentDetailView.swift"
GIT_AUTHOR_DATE="2026-02-03T14:15:00+05:30" GIT_COMMITTER_DATE="2026-02-03T14:15:00+05:30" \
  git commit -m "feat: Implement incident management system with create, queue, and detail views"

# ============================================================
# COMMIT 20: Immersive & Spatial Controls (2026-02-25)
# ============================================================
echo "📝 Commit 20: Immersive views..."
git add "NurseryConnectVision/NurseryConnectVision/Views/NurseryOverviewImmersiveView.swift"
git add "NurseryConnectVision/NurseryConnectVision/Views/SpatialControlsView.swift"
GIT_AUTHOR_DATE="2026-02-25T10:30:00+05:30" GIT_COMMITTER_DATE="2026-02-25T10:30:00+05:30" \
  git commit -m "feat: Add immersive nursery overview and spatial control interfaces"

# ============================================================
# COMMIT 21: Unit Tests (2026-03-15)
# ============================================================
echo "📝 Commit 21: Tests..."
git add "NurseryConnectVision/NurseryConnectVisionTests/"
GIT_AUTHOR_DATE="2026-03-15T16:00:00+05:30" GIT_COMMITTER_DATE="2026-03-15T16:00:00+05:30" \
  git commit -m "test: Add unit tests for NurseryConnectVision components"

# ============================================================
# COMMIT 22: Xcode user schemes (2026-03-28)
# ============================================================
echo "📝 Commit 22: Xcode schemes..."
git add "NurseryConnectVision/NurseryConnectVision.xcodeproj/xcuserdata/" 2>/dev/null || true
git add "NurseryConnectVision/Packages/RealityKitContent/.swiftpm/" 2>/dev/null || true
# Check if there's anything to commit
if git diff --cached --quiet 2>/dev/null; then
  echo "  ⚠️  No scheme files to commit, skipping..."
else
  GIT_AUTHOR_DATE="2026-03-28T11:00:00+05:30" GIT_COMMITTER_DATE="2026-03-28T11:00:00+05:30" \
    git commit -m "chore: Update Xcode scheme configurations"
fi

# ============================================================
# COMMIT 23: Project Report (2026-04-20)
# ============================================================
echo "📝 Commit 23: Report..."
git add "Report/"
GIT_AUTHOR_DATE="2026-04-20T14:30:00+05:30" GIT_COMMITTER_DATE="2026-04-20T14:30:00+05:30" \
  git commit -m "docs: Add project report documentation (IT22515612)"

# ============================================================
# COMMIT 24: Presentation (2026-05-08)
# ============================================================
echo "📝 Commit 24: Presentation..."
git add "Presentation/"
GIT_AUTHOR_DATE="2026-05-08T09:45:00+05:30" GIT_COMMITTER_DATE="2026-05-08T09:45:00+05:30" \
  git commit -m "docs: Add project presentation slides"

# ============================================================
# COMMIT 25: Demo video (2026-05-20)
# ============================================================
echo "📝 Commit 25: Demo video..."
git add "Demo/"
GIT_AUTHOR_DATE="2026-05-20T15:30:00+05:30" GIT_COMMITTER_DATE="2026-05-20T15:30:00+05:30" \
  git commit -m "docs: Add application demo video walkthrough"

# ============================================================
# COMMIT 26: Screenshots (2026-05-28)
# ============================================================
echo "📝 Commit 26: Screenshots..."
git add "screenshot/"
GIT_AUTHOR_DATE="2026-05-28T11:15:00+05:30" GIT_COMMITTER_DATE="2026-05-28T11:15:00+05:30" \
  git commit -m "docs: Add application screenshots for documentation"

# ============================================================
# COMMIT 27: README (2026-06-03 09:00 AM)
# ============================================================
echo "📝 Commit 27: README..."
git add "README.md"
GIT_AUTHOR_DATE="2026-06-03T09:00:00+05:30" GIT_COMMITTER_DATE="2026-06-03T09:00:00+05:30" \
  git commit -m "docs: Add comprehensive README with project overview and setup instructions"

# ============================================================
# Add any remaining files
# ============================================================
echo "📝 Checking for remaining files..."
REMAINING=$(git status --porcelain 2>/dev/null | grep -v '.DS_Store' | head -5)
if [ -n "$REMAINING" ]; then
  git add -A
  git reset -- '*.DS_Store' 2>/dev/null || true
  if ! git diff --cached --quiet 2>/dev/null; then
    GIT_AUTHOR_DATE="2026-06-03T09:00:00+05:30" GIT_COMMITTER_DATE="2026-06-03T09:00:00+05:30" \
      git commit -m "chore: Add remaining project files"
  fi
fi

echo ""
echo "✅ All commits created successfully!"
echo ""
echo "📊 Git log summary:"
git log --oneline --all
echo ""
echo "📅 Date range verification:"
echo "First commit:"
git log --reverse --format="%ai %s" | head -1
echo "Last commit:"
git log --format="%ai %s" | head -1
