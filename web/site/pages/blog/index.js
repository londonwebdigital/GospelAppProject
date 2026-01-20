import Layout from '../../components/Layout';
import SEO from '../../components/SEO';
import Link from 'next/link';
import blogPosts from '../../data/blogPosts';

export default function BlogIndex() {
  return (
    <Layout>
      <SEO title="Bridge Blog" path="/blog" />
      <section className="hero">
        <div className="container">
          <h1>Blog</h1>
          <p>Thoughts on meaning, peace, identity, relationships, and soft steps toward faith.</p>
        </div>
      </section>

      <section className="section">
        <div className="container grid">
          {blogPosts.map((post) => (
            <div className="card" key={post.slug}>
              <span className="pill">{post.category}</span>
              <h3>{post.title}</h3>
              <p>{post.excerpt}</p>
              <Link href={`/blog/${post.slug}`}>Read →</Link>
            </div>
          ))}
        </div>
      </section>
    </Layout>
  );
}
