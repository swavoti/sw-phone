import { Safety, safetyMetadata } from "@/components/Safety";
import { type Params, translated } from "../params";

export const dynamicParams = false;
export const generateStaticParams = translated;
export const generateMetadata = async ({ params }: Params) => safetyMetadata((await params).lang);

export default async function IsOneDialerSafe({ params }: Params) {
  return <Safety lang={(await params).lang} />;
}
