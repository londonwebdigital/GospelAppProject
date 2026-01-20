import Layout from '../components/Layout';
import SEO from '../components/SEO';

export default function Download() {
  return (
    <Layout>
      <SEO title="Download Bridge" path="/download" />
      <section className="hero">
        <div className="container">
          <h1>Download Bridge</h1>
          <p>Mobile app coming soon for iOS and Android. For now, run the demo locally.</p>
          <p className="notice">Local demo keeps your journal entries on device.</p>
        </div>
      </section>
    </Layout>
  );
}
