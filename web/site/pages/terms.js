import Layout from '../components/Layout';
import SEO from '../components/SEO';

export default function Terms() {
  return (
    <Layout>
      <SEO title="Terms" path="/terms" />
      <section className="hero">
        <div className="container">
          <h1>Terms</h1>
          <p>Bridge is a support tool and not a replacement for professional care or emergency services.</p>
        </div>
      </section>
    </Layout>
  );
}
