import Layout from '../components/Layout';
import SEO from '../components/SEO';

export default function Privacy() {
  return (
    <Layout>
      <SEO title="Privacy" path="/privacy" />
      <section className="hero">
        <div className="container">
          <h1>Privacy</h1>
          <p>
            Your journal is private. In demo mode, entries stay on your device. We do not log raw journal text
            to analytics or server logs.
          </p>
        </div>
      </section>
    </Layout>
  );
}
