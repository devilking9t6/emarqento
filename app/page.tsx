const cards = [
  ["🛍️","Main catalog","Manage the central product catalog"],
  ["🏪","Sellers","Review seller applications and status"],
  ["📦","Seller listings","View seller product listings"],
  ["🚚","Orders","Track customer and admin-assigned orders"],
  ["💳","Wallet ledger","Review real, pending and demo entries separately"],
  ["🛟","Support","Manage seller and customer support"]
];
export default function Home() {
  return <main>
    <header><div className="brand">E-<span>MARQENTO</span></div><nav>Marketplace&nbsp;&nbsp; Seller Portal&nbsp;&nbsp; Admin</nav><button>Sign in</button></header>
    <section className="hero"><p className="eyebrow">GLOBAL MARKETPLACE PLATFORM</p><h1>Your world.<br/>One marketplace.</h1><p>Discover products, build a storefront, and manage marketplace operations in one place.</p><div className="actions"><button>Explore marketplace</button><button className="ghost">Become a seller</button></div></section>
    <section className="content"><h2>Platform workspace</h2><p className="muted">Starter dashboard modules — connect authentication and database before using with real sellers.</p><div className="grid">{cards.map(([icon,title,desc])=><article key={title}><div className="icon">{icon}</div><h3>{title}</h3><p>{desc}</p></article>)}</div></section>
    <footer>E-MARQENTO · Development starter · Not yet accepting real payments</footer>
  </main>;
}
