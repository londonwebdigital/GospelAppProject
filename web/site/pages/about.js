import Layout from '../components/Layout';
import SEO from '../components/SEO';

export default function About() {
  return (
    <Layout>
      <SEO title="About Bridge" path="/about" />
      <section className="hero">
        <div className="container">
          <h1>About Bridge</h1>
          <p>
            Bridge is a calm, faith-rooted experience designed to be gentle upfront. It draws on Ancient Wisdom
            and Timeless Truth, and lets you decide if and when you want the original sources.
          </p>
        </div>
      </section>

      <section className="section">
        <div className="container">
          <div className="card">
            <h3>What we believe about users</h3>
            <p>You are not broken. You are human, and you are allowed to take your time.</p>
            <p>The journey moves from pain to clarity to purpose to faith — on your terms.</p>
          </div>
        </div>
      </section>
    </Layout>
  );
}
