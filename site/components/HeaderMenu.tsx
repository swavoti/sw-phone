"use client";

import { type MouseEvent, type ReactNode, type RefObject, useEffect, useRef, useState } from "react";
import { createPortal } from "react-dom";
import Link from "next/link";
import { CheckIcon, GlobeIcon, ListIcon, XIcon } from "@phosphor-icons/react";

export type MenuLink = { label: string; href: string; external?: boolean };
/** One language of the page: its own name, its code and the page's address in it. */
export type LanguageLink = { lang: string; name: string; href: string; current: boolean };

/** A header button's panel: open state, closing on Escape, a tap outside it or scrolling. */
function usePanel() {
  const [open, setOpen] = useState(false);
  const root = useRef<HTMLDivElement>(null);
  const panel = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (!open) return;
    const onKey = (e: KeyboardEvent) => e.key === "Escape" && setOpen(false);
    const onDown = (e: PointerEvent) => root.current?.contains(e.target as Node) || panel.current?.contains(e.target as Node) || setOpen(false);
    // Scrolling down hides the header (Motion.tsx), so the panel goes with it.
    const onScroll = () => setOpen(false);
    document.addEventListener("keydown", onKey);
    document.addEventListener("pointerdown", onDown);
    window.addEventListener("scroll", onScroll, { passive: true });
    return () => {
      document.removeEventListener("keydown", onKey);
      document.removeEventListener("pointerdown", onDown);
      window.removeEventListener("scroll", onScroll);
    };
  }, [open]);

  return { open, setOpen, root, panel };
}

/** A header button's panel, in <body>: a blur nested in another blur only sees its parent, not the page. Aligned with the header's end unless `left` is given. */
function Panel({ id, panel, className, left, children }: { id: string; panel: RefObject<HTMLDivElement | null>; className: string; left?: number; children: ReactNode }) {
  return createPortal(
    <div
      ref={panel}
      id={id}
      style={left === undefined ? undefined : { left }}
      className={`glass fixed top-20 z-50 rounded-[var(--radius-card)] p-2 ${left === undefined ? "end-[clamp(16px,4.4vw,64px)]" : ""} ${className}`}
    >
      {children}
    </div>,
    document.body,
  );
}

/** The header's links on phones, where the pill only has room for Get the app: a round button beside it opens them in a glass panel. */
export function MobileMenu({ links, open: openLabel, close: closeLabel }: { links: MenuLink[]; open: string; close: string }) {
  const { open, setOpen, root, panel } = usePanel();
  const close = () => setOpen(false);
  const item = "press block rounded-2xl px-5 py-3.5 text-[17px] font-semibold text-ink transition-colors hover:bg-white/10";
  return (
    <div ref={root} className="relative ms-1.5 md:hidden">
      <button
        type="button"
        aria-label={open ? closeLabel : openLabel}
        aria-expanded={open}
        aria-controls="mobile-menu"
        onClick={() => setOpen((o) => !o)}
        className="press grid h-10 w-10 place-items-center rounded-full bg-white/10 text-ink transition-colors hover:bg-white/[0.16]"
      >
        {open ? <XIcon size={20} weight="bold" /> : <ListIcon size={20} weight="bold" />}
      </button>
      {open && (
        <Panel id="mobile-menu" panel={panel} className="w-[min(78vw,280px)] md:hidden">
          {links.map((l) =>
            l.external ? (
              <a key={l.href} href={l.href} target="_blank" rel="noopener noreferrer" onClick={close} className={item}>
                {l.label}
              </a>
            ) : (
              <Link key={l.href} href={l.href} onClick={close} className={item}>
                {l.label}
              </Link>
            ),
          )}
        </Panel>
      )}
    </div>
  );
}

const PANEL_WIDTH = 224; // w-56

/** The header's language switch, a glass button of its own beside the pill: a globe (and the language's code from tablets up), opening the list of languages. */
export function LanguageMenu({ languages, label }: { languages: LanguageLink[]; label: string }) {
  const { open, setOpen, root, panel } = usePanel();
  const current = languages.find((l) => l.current);
  // Under the globe, its start edge on the button's (the right one in Arabic), kept 16 px inside the screen.
  const [left, setLeft] = useState(0);
  const toggle = (e: MouseEvent<HTMLButtonElement>) => {
    const r = e.currentTarget.getBoundingClientRect();
    const x = getComputedStyle(e.currentTarget).direction === "rtl" ? r.right - PANEL_WIDTH : r.left;
    setLeft(Math.max(16, Math.min(x, document.documentElement.clientWidth - PANEL_WIDTH - 16)));
    setOpen((o) => !o);
  };
  return (
    <div ref={root}>
      <button
        type="button"
        aria-label={label}
        aria-expanded={open}
        aria-controls="language-menu"
        onClick={toggle}
        className="glass press inline-flex h-[52px] min-w-[52px] items-center justify-center gap-1.5 rounded-full px-4 text-[15px] text-ink-2 transition-colors hover:text-ink aria-expanded:text-ink max-md:px-0"
      >
        <GlobeIcon size={19} weight="bold" aria-hidden />
        <span className="text-[14px] font-semibold uppercase max-md:sr-only">{current?.lang}</span>
      </button>
      {open && (
        <Panel id="language-menu" panel={panel} left={left} className="w-56">
          <nav aria-label={label}>
            {languages.map((l) => (
              <Link
                key={l.lang}
                href={l.href}
                lang={l.lang}
                hrefLang={l.lang}
                aria-current={l.current ? "page" : undefined}
                onClick={() => setOpen(false)}
                className="press flex items-center justify-between rounded-2xl px-4 py-3 text-[16px] text-ink-2 transition-colors hover:bg-white/10 hover:text-ink aria-[current]:font-semibold aria-[current]:text-ink"
              >
                {l.name}
                {l.current && <CheckIcon size={16} weight="bold" aria-hidden />}
              </Link>
            ))}
          </nav>
        </Panel>
      )}
    </div>
  );
}
