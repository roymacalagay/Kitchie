CREATE TABLE household (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 name VARCHAR(120) NOT NULL,
 currency CHAR(3) NOT NULL DEFAULT 'DKK',
 locale VARCHAR(10) NOT NULL DEFAULT 'da-DK',
 weekly_budget NUMERIC(10,2),
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE ingredient (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 canonical_name VARCHAR(180) NOT NULL UNIQUE,
 category VARCHAR(60),
 base_unit VARCHAR(20) NOT NULL,
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE pantry_item (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 household_id UUID NOT NULL REFERENCES household(id) ON DELETE CASCADE,
 ingredient_id UUID REFERENCES ingredient(id),
 display_name VARCHAR(180) NOT NULL,
 quantity NUMERIC(12,3) NOT NULL DEFAULT 0 CHECK (quantity >= 0),
 unit VARCHAR(20) NOT NULL,
 expires_on DATE,
 storage_location VARCHAR(40),
 updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE INDEX idx_pantry_household ON pantry_item(household_id);
CREATE TABLE recipe (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 household_id UUID REFERENCES household(id) ON DELETE CASCADE,
 name VARCHAR(220) NOT NULL,
 source_url TEXT,
 source_type VARCHAR(30),
 servings INTEGER NOT NULL DEFAULT 4,
 prep_minutes INTEGER,
 instructions JSONB NOT NULL DEFAULT '[]'::jsonb,
 extraction_status VARCHAR(30) NOT NULL DEFAULT 'CONFIRMED',
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE recipe_ingredient (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 recipe_id UUID NOT NULL REFERENCES recipe(id) ON DELETE CASCADE,
 ingredient_id UUID REFERENCES ingredient(id),
 display_name VARCHAR(180) NOT NULL,
 quantity NUMERIC(12,3),
 unit VARCHAR(20),
 quantity_is_estimated BOOLEAN NOT NULL DEFAULT false
);
CREATE TABLE meal_plan (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 household_id UUID NOT NULL REFERENCES household(id) ON DELETE CASCADE,
 week_start DATE NOT NULL,
 budget NUMERIC(10,2),
 status VARCHAR(20) NOT NULL DEFAULT 'DRAFT',
 created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
 UNIQUE(household_id, week_start)
);
CREATE TABLE meal_plan_entry (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 meal_plan_id UUID NOT NULL REFERENCES meal_plan(id) ON DELETE CASCADE,
 recipe_id UUID REFERENCES recipe(id),
 planned_date DATE NOT NULL,
 meal_type VARCHAR(20) NOT NULL DEFAULT 'DINNER',
 servings INTEGER NOT NULL DEFAULT 4
);
CREATE TABLE grocery_list (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 household_id UUID NOT NULL REFERENCES household(id) ON DELETE CASCADE,
 meal_plan_id UUID REFERENCES meal_plan(id) ON DELETE SET NULL,
 name VARCHAR(160) NOT NULL,
 status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
 created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE grocery_list_item (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 grocery_list_id UUID NOT NULL REFERENCES grocery_list(id) ON DELETE CASCADE,
 ingredient_id UUID REFERENCES ingredient(id),
 display_name VARCHAR(180) NOT NULL,
 required_quantity NUMERIC(12,3),
 purchase_quantity NUMERIC(12,3),
 unit VARCHAR(20),
 checked BOOLEAN NOT NULL DEFAULT false
);
CREATE TABLE retailer (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 name VARCHAR(120) NOT NULL UNIQUE,
 country CHAR(2) NOT NULL DEFAULT 'DK',
 active BOOLEAN NOT NULL DEFAULT true
);
CREATE TABLE retailer_product (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 retailer_id UUID NOT NULL REFERENCES retailer(id),
 ean VARCHAR(20),
 name VARCHAR(220) NOT NULL,
 brand VARCHAR(120),
 package_quantity NUMERIC(12,3),
 package_unit VARCHAR(20),
 product_url TEXT,
 UNIQUE(retailer_id, ean)
);
CREATE TABLE product_offer (
 id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
 retailer_product_id UUID NOT NULL REFERENCES retailer_product(id) ON DELETE CASCADE,
 price_dkk NUMERIC(10,2) NOT NULL,
 is_promotion BOOLEAN NOT NULL DEFAULT false,
 valid_from TIMESTAMPTZ,
 valid_until TIMESTAMPTZ,
 observed_at TIMESTAMPTZ NOT NULL,
 source VARCHAR(80) NOT NULL
);
CREATE INDEX idx_offer_product_observed ON product_offer(retailer_product_id, observed_at DESC);
