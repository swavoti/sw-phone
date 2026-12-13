"use client";

import { useRef, useState } from "react";
import { CheckIcon, CopyIcon } from "@phosphor-icons/react";

/** A block of text to paste somewhere else (an AI prompt), with a button that copies it. */
export function CopyPrompt({ text, copy, copied }: { text: string; copy: string; copied: string }) {
  const [done, setDone] = useState(false);
  const pre = useRef<HTMLPreElement>(null);
  const onCopy = async () => {
    try {
      await navigator.clipboard.writeText(text);
      setDone(true);
      setTimeout(() => setDone(false), 2000);
    } catch {
      // No clipboard access (blocked, or not https): select the text so it can be copied by hand.
      if (pre.current) getSelection()?.selectAllChildren(pre.current);
    }
  };
  return (
    <figure className="my-6 rounded-[var(--radius-card)] bg-card p-5 md:p-6">
      <pre ref={pre} className="m-0 font-sans text-[15px] leading-[1.6] whitespace-pre-wrap text-ink-2 [overflow-wrap:anywhere]">{text}</pre>
      <button
        type="button"
        onClick={onCopy}
        aria-live="polite"
        className="press mt-5 inline-flex h-11 items-center gap-2 rounded-full bg-white/10 px-5 text-[15px] font-semibold text-ink transition-colors hover:bg-white/[0.16]"
      >
        {done ? <CheckIcon size={18} weight="bold" aria-hidden /> : <CopyIcon size={18} weight="bold" aria-hidden />}
        {done ? copied : copy}
      </button>
    </figure>
  );
}
