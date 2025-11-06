declare const process: any;

const nextConfig = {
  reactStrictMode: true,
  swcMinify: true,
  experimental: {
    fileSystemPolling: true,
  },
  // Añade esto para forzar el host:
  serverOptions: {
    host: "0.0.0.0",
  },
  // Exponer NEXT_PUBLIC_API_URL en tiempo de build/run usando API_PORT si no está definida
  env: ((): { NEXT_PUBLIC_API_URL: string } => {
    const env = (
      typeof process !== "undefined" ? (process as any).env : {}
    ) as Record<string, string | undefined>;
    return {
      NEXT_PUBLIC_API_URL:
        env.NEXT_PUBLIC_API_URL || `http://localhost:${env.API_PORT || "4000"}`,
    };
  })(),
};

export default nextConfig;
