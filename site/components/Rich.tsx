import Link from "next/link";

/** Light markup for guide text: **bold**, `code` and [links](url). A link starting with / stays on this site. */
export function Rich({ text }: { text: string }) {
  return text.split(/(\*\*[^*]+\*\*|`[^`]+`|\[[^\]]+\]\([^)]+\))/).map((s, i) => {
    if (s.startsWith("**")) return <strong key={i}>{s.slice(2, -2)}</strong>;
    if (s.startsWith("`")) return <code key={i}>{s.slice(1, -1)}</code>;
    const link = /^\[([^\]]+)\]\(([^)]+)\)$/.exec(s);
    if (!link) return s;
    const [, label, url] = link;
    return url.startsWith("/") ? (
      <Link key={i} href={url}>
        {label}
      </Link>
    ) : url.startsWith("#") ? (
      <a key={i} href={url}>
        {label}
      </a>
    ) : (
      <a key={i} href={url} target="_blank" rel="noopener noreferrer">
        {label}
      </a>
    );
  });
}
