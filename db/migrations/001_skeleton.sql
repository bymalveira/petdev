CREATE EXTENSION IF NOT EXISTS citext;

CREATE TYPE shop_role AS ENUM ('OWNER', 'EMPLOYEE');

CREATE TABLE IF NOT EXISTS users (
  id                INTEGER GENERATED ALWAYS AS IDENTITY,
  email             citext NOT NULL,
  password_hash     text   NOT NULL,
  name              text   NOT NULL,
  is_platform_admin boolean NOT NULL DEFAULT false,
  created_at        timestamptz NOT NULL DEFAULT now(),

  CONSTRAINT pk_users PRIMARY KEY (id),
  CONSTRAINT unique_users_email UNIQUE (email)
);

CREATE TABLE IF NOT EXISTS shop (
  id         INTEGER GENERATED ALWAYS AS IDENTITY,
  name       text NOT NULL,
  slug       text NOT NULL,
  is_active  boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now(),

  CONSTRAINT pk_shop PRIMARY KEY (id),
  CONSTRAINT unique_shop_slug UNIQUE (slug)
);

CREATE TABLE IF NOT EXISTS membership (
  id_user INTEGER   NOT NULL,
  id_shop INTEGER   NOT NULL,
  role    shop_role NOT NULL DEFAULT 'EMPLOYEE',

  CONSTRAINT pk_membership PRIMARY KEY (id_user, id_shop),
  CONSTRAINT fk_membership_user FOREIGN KEY (id_user) REFERENCES users (id) ON DELETE CASCADE,
  CONSTRAINT fk_membership_shop FOREIGN KEY (id_shop) REFERENCES shop (id)  ON DELETE CASCADE
);