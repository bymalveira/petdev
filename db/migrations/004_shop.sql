CREATE TABLE IF NOT EXISTS shop (
  id         INTEGER GENERATED ALWAYS AS IDENTITY,
  name       text NOT NULL,
  slug       text NOT NULL,
  is_active  boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now(),

  CONSTRAINT pk_shop PRIMARY KEY (id),
  CONSTRAINT unique_shop_slug UNIQUE (slug)
);