import React from 'react';
import {createRoot} from 'react-dom/client';
import {initCart} from './legacy/cartSync.js';
(async()=>{await initCart();const {loadDatabaseProducts}=await import('./legacy/commerce.js');const {default:App}=await import('./App.jsx');await loadDatabaseProducts().catch(e=>console.warn(e.message));createRoot(document.getElementById('root')).render(<App/>);})();
