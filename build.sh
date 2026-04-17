set -euo pipefail

cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j"$(nproc)"

OUT_ROOT="renders"
SHOWCASE_DIR="${OUT_ROOT}/showcase"
CUBEMAP_DIR="${OUT_ROOT}/cubemap"
PORTAL_DIR="${OUT_ROOT}/portal"
OVERLAP_DIR="${OUT_ROOT}/overlap"
HARMONIC_DIR="${OUT_ROOT}/harmonic"

mkdir -p \
  "${SHOWCASE_DIR}" \
  "${CUBEMAP_DIR}" \
  "${PORTAL_DIR}" \
  "${OVERLAP_DIR}" \
  "${HARMONIC_DIR}"

DEFAULT_CUBEMAP="assets/cubemaps/cubemap_autumn/autumn_positive_x.png"

echo "Rendering showcase scene..."
build/bin/ray -r 6 -w 720 \
  assets/custom/custom4.json \
  "${SHOWCASE_DIR}/custom4.png"

echo "Rendering cubemap mesh demo..."
build/bin/ray -r 5 -w 720 \
  -c "${DEFAULT_CUBEMAP}" \
  assets/scenes/trimesh/dragon4.json \
  "${CUBEMAP_DIR}/dragon4_autumn.png"

echo "Rendering portal demos..."
build/bin/ray -r 5 -w 640 \
  assets/custom/portal_rect.json \
  "${PORTAL_DIR}/portal_rect.png"
build/bin/ray -r 5 -w 640 \
  assets/custom/portal_circle.json \
  "${PORTAL_DIR}/portal_circle.png"

echo "Rendering overlap refraction demo..."
RAY_ENABLE_OVERLAP_REFRACTION=1 \
  build/bin/ray -r 7 -w 640 \
  assets/custom/custom_overlap.json \
  "${OVERLAP_DIR}/custom_overlap.png"

echo "Rendering harmonic tracing demos..."
RAY_ENABLE_HARMONIC_TRACING=1 RAY_HARMONIC_MODE=riemann \
  build/bin/ray -r 7 -w 640 \
  assets/custom/harmonic_riemann.json \
  "${HARMONIC_DIR}/harmonic_riemann.png"
RAY_ENABLE_HARMONIC_TRACING=1 RAY_HARMONIC_MODE=gyroid \
  build/bin/ray -r 7 -w 640 \
  assets/custom/harmonic_gyroid.json \
  "${HARMONIC_DIR}/harmonic_gyroid.png"

echo "Done."
echo "Outputs:"
echo "  Showcase: ${SHOWCASE_DIR}/custom4.png"
echo "  Cubemap:  ${CUBEMAP_DIR}/dragon4_autumn.png"
echo "  Portals:  ${PORTAL_DIR}/"
echo "  Overlap:  ${OVERLAP_DIR}/custom_overlap.png"
echo "  Harmonic: ${HARMONIC_DIR}/"
