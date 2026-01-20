import { render, screen } from '@testing-library/react';
import Home from '../pages/index';
import HowItWorks from '../pages/how-it-works';
import Paths from '../pages/paths';
import BlogIndex from '../pages/blog/index';
import BlogPost, { getStaticPaths, getStaticProps } from '../pages/blog/[slug]';
import SEO from '../components/SEO';
import blogPosts from '../data/blogPosts';

jest.mock('next/head', () => ({
  __esModule: true,
  default: ({ children }) => <>{children}</>,
}));

jest.mock('next/link', () => ({
  __esModule: true,
  default: ({ href, children }) => <a href={href}>{children}</a>,
}));

describe('Web pages render', () => {
  it('renders the home headline', () => {
    render(<Home />);
    expect(screen.getByText('Feeling lost? You’re not alone.')).toBeInTheDocument();
  });

  it('renders the reveal system section', () => {
    render(<HowItWorks />);
    expect(screen.getByText('The Reveal System')).toBeInTheDocument();
    expect(screen.getByText('Level 0:')).toBeInTheDocument();
  });

  it('renders paths list', () => {
    render(<Paths />);
    expect(screen.getByText('From Lost to Grounded')).toBeInTheDocument();
  });

  it('renders blog index items', () => {
    render(<BlogIndex />);
    expect(screen.getByRole('heading', { name: 'Blog' })).toBeInTheDocument();
    expect(screen.getByText(blogPosts[0].title)).toBeInTheDocument();
  });

  it('renders a blog post', () => {
    const post = blogPosts[0];
    render(<BlogPost post={post} />);
    expect(screen.getByText(post.title)).toBeInTheDocument();
    expect(screen.getByText(post.content[0])).toBeInTheDocument();
  });

  it('builds static paths and props', async () => {
    const paths = await getStaticPaths();
    expect(paths.paths.length).toBe(blogPosts.length);
    const props = await getStaticProps({ params: { slug: blogPosts[0].slug } });
    expect(props.props.post.title).toBe(blogPosts[0].title);
  });

  it('renders SEO defaults and custom values', () => {
    const { rerender } = render(<SEO />);
    expect(screen.getByText('Bridge — Calm guidance from ancient wisdom')).toBeInTheDocument();
    rerender(<SEO title="Custom Title" description="Custom description" path="/custom" />);
    expect(screen.getByText('Custom Title')).toBeInTheDocument();
  });
});
