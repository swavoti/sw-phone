import { Fragment } from "react";
import type { Metadata } from "next";
import Link from "next/link";
import { CaretLeftIcon, GithubLogoIcon } from "@phosphor-icons/react/dist/ssr";
import { Footer } from "@/components/Footer";
import { Blocks, Card } from "@/components/RecorderGuide";
import { SmoothScroll } from "@/components/SmoothScroll";
import { Toc } from "@/components/Toc";
import { EMAIL, PLAY_URL, REPO_URL } from "@/app/links";
import { type Block, DICTS, type Lang, alternates, fill, href } from "@/i18n";

const LINKS = { repo: REPO_URL, play: PLAY_URL, email: EMAIL };
const withLinks = (b: Block): Block =>
  "prompt" in b ? { prompt: fill(b.prompt, LINKS) } : "p" in b ? { p: fill(b.p, LINKS) } : "ul" in b ? { ul: b.ul.map((s) => fill(s, LINKS)) } : { ol: b.ol.map((s) => fill(s, LINKS)) };

export function safetyMetadata(lang: Lang): Metadata {
  const t = DICTS[lang].meta;
  return { title: t.safetyTitle, description: t.safetyDescription, alternates: alternates(lang, "/safety/"), openGraph: { locale: lang } };
}

/** Is One Dialer safe: what it can and can't touch, what leaves the phone, and how anyone can check. Laid out like the recorder guide. */
export function Safety({ lang }: { lang: Lang }) {
  const t = DICTS[lang].safety;
  return (
    <>
      <SmoothScroll />
      <header className="subpage-bar sticky top-0 z-50 flex h-[72px] items-center gap-4 px-[clamp(16px,4.4vw,64px)]">
        <Link href={href(lang)} aria-label={t.back} className="glass press grid h-11 w-11 place-items-center rounded-full">
          <CaretLeftIcon size={20} weight="bold" className="rtl:-scale-x-100" />
        </Link>
        <span aria-hidden className="subpage-title text-[18px] font-semibold tracking-[-0.02em]">
          {t.title}
        </span>
      </header>

      <main className="mx-auto max-w-[1440px] px-[clamp(16px,4.4vw,64px)] pt-8 pb-28 md:pt-14 md:pb-40">
        <h1 className="text-[clamp(3rem,8vw,6rem)] leading-[0.94] font-bold tracking-[-0.04em]">
          {t.h1}
          <br />
          <span className="text-ink-2">{t.h1b}</span>
        </h1>
        <p className="mt-7 max-w-[46ch] text-[18px] leading-relaxed text-ink-2">{t.lead}</p>
        <div className="mt-10">
          <a href={REPO_URL} target="_blank" rel="noopener noreferrer" className="press lit inline-flex h-14 items-center gap-2.5 rounded-full px-7 text-[16px] font-semibold">
            <GithubLogoIcon size={20} weight="fill" />
            {t.code}
          </a>
        </div>

        <div className="mt-20 grid grid-cols-1 gap-5 md:mt-28 lg:grid-cols-2">
          <Card title={t.canTitle} items={t.can} good />
          <Card title={t.cantTitle} items={t.cant} good={false} />
        </div>

        <div className="mt-24 grid grid-cols-1 gap-x-10 gap-y-12 md:mt-36 lg:grid-cols-12">
          <Toc sections={t.sections} label={t.toc} className="lg:sticky lg:top-28 lg:col-span-4 lg:self-start" />
          <article className="policy guide lg:col-span-8">
            {t.sections.map((s) => (
              <Fragment key={s.id}>
                <h2 id={s.id}>{s.title}</h2>
                <Blocks blocks={s.blocks.map(withLinks)} copy={t} />
              </Fragment>
            ))}
          </article>
        </div>
      </main>

      <Footer recorder={false} lang={lang} page="/safety/" />
    </>
  );
}
