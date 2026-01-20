import Head from 'next/head';

export default function SEO({
  title = 'Bridge — Calm guidance from ancient wisdom',
  description = 'A gentle, step-by-step journey from pain to clarity to purpose to faith. You control how much is revealed.',
  path = '/',
}) {
  const baseUrl = 'https://example.com';
  const url = `${baseUrl}${path}`;

  return (
    <Head>
      <title>{title}</title>
      <meta name="description" content={description} />
      <link rel="canonical" href={url} />
      <meta property="og:title" content={title} />
      <meta property="og:description" content={description} />
      <meta property="og:type" content="website" />
      <meta property="og:url" content={url} />
      <meta name="twitter:card" content="summary_large_image" />
    </Head>
  );
}
