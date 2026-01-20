import Link from 'next/link';

export default function Layout({ children }) {
  return (
    <div>
      <div className="container">
        <nav className="nav">
          <Link href="/">Bridge</Link>
          <div className="nav-links">
            <Link href="/how-it-works">How it works</Link>
            <Link href="/paths">Paths</Link>
            <Link href="/blog">Blog</Link>
            <Link href="/about">About</Link>
            <Link href="/download">Download</Link>
          </div>
        </nav>
      </div>
      <main>{children}</main>
      <footer className="footer">
        <div className="container">
          <p>Bridge is a calm companion for people seeking clarity and purpose.</p>
          <div className="nav-links">
            <Link href="/privacy">Privacy</Link>
            <Link href="/terms">Terms</Link>
          </div>
        </div>
      </footer>
    </div>
  );
}
