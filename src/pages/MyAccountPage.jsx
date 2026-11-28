import React,{useEffect,useState} from 'react';
export default function MyAccountPage(){
 const [data,D]=useState(null),[msg,M]=useState('');
 const token=sessionStorage.getItem('ne-account');
 const headers={Authorization:'Bearer '+token,'Content-Type':'application/json'};
 useEffect(()=>{if(token)fetch('/api/account/me',{headers}).then(async r=>{if(!r.ok)throw Error('Please sign in again');D(await r.json())}).catch(e=>M(e.message))},[token]);
 return <div className="page-content wf-account ne-restored-account">
 <section className="page-hero"><div className="eyebrow">Your NINE EASTERN</div><h1 className="page-title">My Account</h1></section>
 <section className="container account-layout"><aside className="account-menu"><a className="active" href="my-account.html">Overview</a><a href="#orders">My orders</a><a href="wishlist.html">Wishlist</a><a href="#address">Address book</a><a href="sign-in.html" onClick={()=>sessionStorage.removeItem('ne-account')}>{token?'Sign out':'Sign in'}</a></aside>
 <div className="wf-account-content"><h2 className="serif">Welcome to your space.</h2><p>Manage your details, orders and considered selections.</p>
 <section className="wf-account-panel" id="orders"><h2 className="serif">Recent orders</h2>{data?.orders?.length?data.orders.map(o=><details key={o.id}><summary>NE-{o.id} · ₹{o.total_paise/100} · {o.status}</summary>{o.details?.items?.map((x,i)=><p key={i}>{x.name} · {x.size} / {x.colour} × {x.qty}</p>)}<p>Payment: {o.payment_status}</p></details>):<p>{data?'No orders to display yet.':'Sign in to view your orders.'}</p>}</section>
 <section className="wf-account-panel" id="address"><h2 className="serif">Address book</h2><p>Saved addresses will be available after backend integration.</p></section>
 {data?.profile?<section className="wf-account-panel"><h2 className="serif">Personal details</h2><form onSubmit={async e=>{e.preventDefault();try{const r=await fetch('/api/account/me',{method:'PUT',headers,body:JSON.stringify(Object.fromEntries(new FormData(e.currentTarget)))});M(r.ok?'Profile saved':'Unable to save profile')}catch{M('Unable to save profile')}}}><p>{data.profile.email}</p><input className="field" name="name" defaultValue={data.profile.name} required/><input className="field" name="mobile" defaultValue={data.profile.mobile} pattern="[6-9][0-9]{9}" required/><button className="btn">Save details</button></form></section>:<div className="ne-restored-actions"><a className="btn" href="sign-in.html">Sign in</a><a className="btn outline" href="create-account.html">Create account</a></div>}
 {msg&&<p role="status">{msg}</p>}<a className="btn" href="shop-all.html">Explore the collection</a></div></section></div>
}
