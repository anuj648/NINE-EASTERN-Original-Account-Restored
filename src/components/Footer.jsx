import React from 'react';
import { handleLegacyClick, handleLegacySubmit } from '../shared/actions.js';

export default function Footer(){
  return <div onClick={handleLegacyClick} onSubmit={handleLegacySubmit}>
    <footer className="footer wf-lux-footer">
      <div className="wf-footer-inner">
        <div className="wf-footer-brand"><a href="index.html" aria-label="NINE EASTERN homepage">NINE EASTERN</a></div>
        <div className="wf-footer-main">
          <div className="wf-footer-navigation">
            <section className="wf-footer-links"><h4>EXPLORE</h4><a href="shop-all.html">Shop All</a><a href="collections.html">Collections</a><a href="about-us.html">Our Story</a><a href="size-guide.html">Size Guide</a></section>
            <section className="wf-footer-links"><h4>CLIENT CARE</h4><a href="shipping.html">Shipping Information</a><a href="returns-refunds.html">Returns &amp; Refunds</a><a href="faq.html">FAQs</a><a href="contact-us.html">Contact Us</a></section>
          </div>
          <section className="wf-footer-newsletter"><h4>LETTERS FROM NINE EASTERN</h4><p>Receive considered notes on new collections, stories and private previews.</p><form className="newsletter wf-footer-email" data-legacy-onsubmit="event.preventDefault();toast('Thank you for subscribing.');this.reset()"><label className="wf-sr-only" htmlFor="wf-footer-email">Email address</label><input id="wf-footer-email" type="email" placeholder="Your email address" autoComplete="email" required/><button type="submit" aria-label="Subscribe to newsletter">→</button></form></section>
        </div>
        <div className="footer-bottom wf-footer-bottom">
          <span className="wf-footer-copyright">© 2026 NINE EASTERN.</span>
          <div className="wf-footer-legal"><a href="privacy-policy.html">Privacy Policy</a><a href="terms-conditions.html">Terms &amp; Conditions</a></div>
          <div className="wf-footer-social"><a href="https://www.instagram.com/" target="_blank" rel="noopener noreferrer">Instagram</a><a href="https://www.pinterest.com/" target="_blank" rel="noopener noreferrer">Pinterest</a></div>
        </div>
      </div>
    </footer>
    <nav className="mobile-bottom"><a href="index.html"><span>⌂</span>Home</a><a href="shop-all.html"><span>⌕</span>Discover</a><a href="shopping-bag.html"><span>♧</span>Bag</a><a href="my-account.html"><span>♙</span>Account</a></nav><div className="toast"></div>
  </div>;
}
