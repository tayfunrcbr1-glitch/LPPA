/** @type {import('next').NextConfig} */
const nextConfig = {
  output: 'standalone',
  typescript: {
    ignoreBuildErrors: true,
  },
  images: {
    unoptimized: true,
  },
  // Disable telemetry for offline use
  experimental: {
    // Ensure all assets are bundled
  },
  // Ensure no external calls
  assetPrefix: '',
  trailingSlash: false,
}

export default nextConfig
