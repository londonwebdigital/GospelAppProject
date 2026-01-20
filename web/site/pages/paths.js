import Layout from '../components/Layout';
import SEO from '../components/SEO';
import Link from 'next/link';

const paths = [
  {
    title: 'From Lost to Grounded',
    description: 'A 7-day path to help you slow down, breathe, and regain steady clarity.',
    status: 'Available'
  },
  { title: 'From Anxious to Anchored', description: 'Coming soon', status: 'Coming soon' },
  { title: 'From Hurt to Healing', description: 'Coming soon', status: 'Coming soon' }
];

export default function Paths() {
  return (
    <Layout>
      <SEO title="Guided paths" path="/paths" />
      <section className="hero">
        <div className="container">
          <h1>Guided paths</h1>
          <p>Short journeys built for calm progress. Start with the first unlocked path.</p>
        </div>
      </section>

      <section className="section">
        <div className="container grid">
          {paths.map((path) => (
            <div className="card" key={path.title}>
              <span className="pill">{path.status}</span>
              <h3>{path.title}</h3>
              <p>{path.description}</p>
            </div>
          ))}
        </div>
      </section>

      <section className="section">
        <div className="container">
          <Link href="/download">Get the app →</Link>
        </div>
      </section>
    </Layout>
  );
}
