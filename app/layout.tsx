import type { Metadata } from "next";
import "./style.css";
export const metadata: Metadata = { title: "E-MARQENTO | Global Marketplace", description: "Marketplace web and seller portal" };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="en"><body>{children}</body></html>;
}
