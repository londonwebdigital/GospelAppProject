import Layout from '../components/Layout';
import SEO from '../components/SEO';
import Link from 'next/link';

export default function HowItWorks() {
  return (
    <Layout>
      <SEO title="How Bridge works" path="/how-it-works" />
      <section className="hero">
        <div className="container">
          <h1>How it works</h1>
          <p>
            Bridge is a calm guide built around a gentle progression: pain → clarity → purpose → faith.
            You control how much is revealed, and when.
          </p>
        </div>
      </section>

      <section className="section">
        <div className="container grid">
          <div className="card">
            <h3>Daily encouragement</h3>
            <p>Short messages and prompts help you take a steady next step.</p>
          </div>
          <div className="card">
            <h3>Guided paths</h3>
            <p>Step-by-step journeys with a pace that fits you.</p>
          </div>
          <div className="card">
            <h3>Private journaling</h3>
            <p>Write freely. You can keep everything in local demo mode.</p>
          </div>
        </div>
      </section>

      <section className="section">
        <div className="container">
          <h2>The Reveal System</h2>
          <div className="card">
            <p><strong>Level 0:</strong> Wisdom only (neutral language)</p>
            <p><strong>Level 1:</strong> Timeless Truth (still neutral)</p>
            <p><strong>Level 2:</strong> Source shown softly (“Words of Life”, optional Bible mention)</p>
            <p><strong>Level 3:</strong> Full references and optional Jesus framing</p>
            <p className="notice">You choose your reveal level at any time. We never force it.</p>
          </div>
          <div style={{ marginTop: 16 }}>
            <Link href="/paths">Explore paths →</Link>
          </div>
        </div>
      </section>
    </Layout>
  );
}
