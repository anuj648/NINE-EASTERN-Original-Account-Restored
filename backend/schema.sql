CREATE TABLE IF NOT EXISTS admins(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,email text UNIQUE NOT NULL,password_hash text NOT NULL,role text NOT NULL DEFAULT 'admin');
CREATE TABLE IF NOT EXISTS customers(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,email text UNIQUE NOT NULL,created_at timestamptz DEFAULT now());
CREATE TABLE IF NOT EXISTS products(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,name text NOT NULL,sku text UNIQUE NOT NULL,stock integer NOT NULL DEFAULT 0 CHECK(stock>=0));
CREATE TABLE IF NOT EXISTS orders(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,customer_id bigint REFERENCES customers(id),total_paise bigint NOT NULL CHECK(total_paise>=0),status text NOT NULL DEFAULT 'pending',payment_status text NOT NULL DEFAULT 'unpaid',created_at timestamptz DEFAULT now());

ALTER TABLE products ADD COLUMN IF NOT EXISTS price_paise integer NOT NULL DEFAULT 0 CHECK(price_paise>=0);
ALTER TABLE products ADD COLUMN IF NOT EXISTS category text NOT NULL DEFAULT 'Clothing';
ALTER TABLE products ADD COLUMN IF NOT EXISTS collection text NOT NULL DEFAULT '';
ALTER TABLE products ADD COLUMN IF NOT EXISTS description text NOT NULL DEFAULT '';
ALTER TABLE products ADD COLUMN IF NOT EXISTS images text[] NOT NULL DEFAULT '{}';
ALTER TABLE products ADD COLUMN IF NOT EXISTS published boolean NOT NULL DEFAULT false;

ALTER TABLE products ADD COLUMN IF NOT EXISTS subcategory text NOT NULL DEFAULT '';
CREATE TABLE IF NOT EXISTS catalogue_terms(kind text NOT NULL, parent text NOT NULL DEFAULT '', name text NOT NULL, PRIMARY KEY(kind,parent,name));
CREATE TABLE IF NOT EXISTS catalogue_migrations(name text PRIMARY KEY);
INSERT INTO catalogue_terms SELECT * FROM (VALUES ('category','Clothing','Tops'),('category','Clothing','Shirts'),('category','Clothing','Dresses'),('category','Clothing','Bottoms'),('category','Clothing','Co-ord Sets'),('category','Jewellery','Earrings'),('category','Jewellery','Necklaces'),('category','Jewellery','Rings'),('category','Jewellery','Bracelets')) AS seed(kind,parent,name) WHERE NOT EXISTS (SELECT 1 FROM catalogue_migrations WHERE name='terms-v1') ON CONFLICT DO NOTHING;
INSERT INTO catalogue_migrations VALUES ('terms-v1') ON CONFLICT DO NOTHING;
INSERT INTO catalogue_terms SELECT DISTINCT 'collection','',collection FROM products WHERE collection<>'' ON CONFLICT DO NOTHING;
CREATE TABLE IF NOT EXISTS product_photos(id uuid PRIMARY KEY, mime text NOT NULL, data bytea NOT NULL);

ALTER TABLE products ADD COLUMN IF NOT EXISTS fabric text NOT NULL DEFAULT '';
ALTER TABLE products ADD COLUMN IF NOT EXISTS material text NOT NULL DEFAULT '';
ALTER TABLE products ADD COLUMN IF NOT EXISTS finish text NOT NULL DEFAULT '';
CREATE TABLE IF NOT EXISTS product_variants(id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY, product_id bigint NOT NULL REFERENCES products(id) ON DELETE CASCADE, sku text UNIQUE NOT NULL, size text NOT NULL DEFAULT '', colour text NOT NULL DEFAULT '', price_paise integer NOT NULL CHECK(price_paise>=0), stock integer NOT NULL CHECK(stock>=0), UNIQUE(product_id,size,colour));
CREATE TABLE IF NOT EXISTS shopping_carts(token uuid PRIMARY KEY, items jsonb NOT NULL DEFAULT '[]', updated_at timestamptz DEFAULT now());
CREATE TABLE IF NOT EXISTS product_colour_images(product_id bigint NOT NULL REFERENCES products(id) ON DELETE CASCADE,colour text NOT NULL,images text[] NOT NULL DEFAULT '{}',PRIMARY KEY(product_id,colour));
ALTER TABLE products ADD COLUMN IF NOT EXISTS gst_bps integer CHECK(gst_bps BETWEEN 0 AND 10000);
CREATE TABLE IF NOT EXISTS payment_attempts(id uuid PRIMARY KEY, provider_order_id text UNIQUE, provider_payment_id text UNIQUE, amount_paise bigint NOT NULL, quote jsonb NOT NULL, method text NOT NULL, status text NOT NULL DEFAULT 'pending', created_at timestamptz DEFAULT now());
ALTER TABLE orders ADD COLUMN IF NOT EXISTS request_id uuid UNIQUE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS details jsonb NOT NULL DEFAULT '{}';
ALTER TABLE orders ADD COLUMN IF NOT EXISTS is_test boolean NOT NULL DEFAULT false;
ALTER TABLE product_colour_images ADD COLUMN IF NOT EXISTS swatch text NOT NULL DEFAULT '';
ALTER TABLE products ADD COLUMN IF NOT EXISTS specifications text NOT NULL DEFAULT '';
ALTER TABLE products ADD COLUMN IF NOT EXISTS shipping_info text NOT NULL DEFAULT '';
ALTER TABLE products ADD COLUMN IF NOT EXISTS return_info text NOT NULL DEFAULT '';
ALTER TABLE customers ADD COLUMN IF NOT EXISTS password_hash text;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS name text NOT NULL DEFAULT '';
ALTER TABLE customers ADD COLUMN IF NOT EXISTS mobile text NOT NULL DEFAULT '';
ALTER TABLE orders ADD COLUMN IF NOT EXISTS account_owner bigint REFERENCES customers(id);
