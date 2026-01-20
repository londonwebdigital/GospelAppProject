import Layout from '../components/Layout';
import SEO from '../components/SEO';
import Link from 'next/link';

export default function Home() {
  return (
    <Layout>
      <SEO title="Feeling lost? You’re not alone. — Bridge" path="/" />
      <section className="hero">
        <div className="container">
          <span className="pill">Calm, neutral guidance</span>
          <h1>Feeling lost? You’re not alone.</h1>
          <p>
            Bridge is a gentle companion for people moving from pain to clarity to purpose to faith. You decide
            how much is revealed, and when.
          </p>
          <div style={{ marginTop: 24, display: 'flex', gap: 16, flexWrap: 'wrap' }}>
            <Link className="button" href="/download">Get the app</Link>
            <Link href="/how-it-works">How it works →</Link>
          </div>
        </div>
      </section>

      <section className="section">
        <div className="container grid">
          <div className="card">
            <span className="pill">Meaning & purpose</span>
            <h3>Find the next steady step</h3>
            <p>Short, guided reflections help you move forward without pressure.</p>
          </div>
          <div className="card">
            <span className="pill">Peace & anxiety</span>
            <h3>Calm your mind in 60 seconds</h3>
            <p>Simple breathing guidance and grounded prompts for quiet moments.</p>
          </div>
          <div className="card">
            <span className="pill">Identity & worth</span>
            <h3>You are more than your worst day</h3>
            <p>Gentle reminders that restore perspective without judgment.</p>
          </div>
        </div>
      </section>

      <section className="section">
        <div className="container grid">
          <div className="card">
            <h3>The Reveal System</h3>
            <p>
              Start with Ancient Wisdom and reveal more only when you choose. No pressure. No pushiness.
            </p>
            <Link href="/how-it-works">Learn about reveal levels →</Link>
          </div>
          <div className="card">
            <h3>Guided paths</h3>
            <p>Try “From Lost to Grounded” — a 7-day path for steady clarity.</p>
            <Link href="/paths">Explore paths →</Link>
          </div>
          <div className="card">
            <h3>Journal privately</h3>
            <p>Write in your own words. Your journal stays yours and remains private in demo mode.</p>
            <Link href="/privacy">Privacy approach →</Link>
          </div>
        </div>
      </section>

      <section className="section">
        <div className="container">
          <h2>Start the journey</h2>
          <p className="notice">Pain → Clarity → Purpose → Faith. Calm, steady, on your terms.</p>
          <div style={{ marginTop: 12 }}>
            <Link className="button" href="/download">Download Bridge</Link>
          </div>
        </div>
      </section>
    </Layout>
  );
}
