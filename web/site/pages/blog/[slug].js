import Layout from '../../components/Layout';
import SEO from '../../components/SEO';
import Link from 'next/link';
import blogPosts from '../../data/blogPosts';

export async function getStaticPaths() {
  return {
    paths: blogPosts.map((post) => ({ params: { slug: post.slug } })),
    fallback: false
  };
}

export async function getStaticProps({ params }) {
  const post = blogPosts.find((entry) => entry.slug === params.slug);
  return { props: { post } };
}

export default function BlogPost({ post }) {
  return (
    <Layout>
      <SEO title={`${post.title} — Bridge`} path={`/blog/${post.slug}`} />
      <section className="hero">
        <div className="container">
          <span className="pill">{post.category}</span>
          <h1>{post.title}</h1>
          <p className="notice">{new Date(post.date).toLocaleDateString()}</p>
        </div>
      </section>

      <section className="section">
        <div className="container">
          {post.content.map((paragraph) => (
            <p key={paragraph}>{paragraph}</p>
          ))}
          <div style={{ marginTop: 24 }}>
            <Link href="/paths">Explore a path →</Link>
          </div>
        </div>
      </section>
    </Layout>
  );
}
