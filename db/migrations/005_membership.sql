CREATE TABLE IF NOT EXISTS membership (
  id_user INTEGER   NOT NULL,
  id_shop INTEGER   NOT NULL,
  role    shop_role NOT NULL DEFAULT 'EMPLOYEE',

  CONSTRAINT pk_membership PRIMARY KEY (id_user, id_shop),
  CONSTRAINT fk_membership_user FOREIGN KEY (id_user) REFERENCES users (id) ON DELETE CASCADE,
  CONSTRAINT fk_membership_shop FOREIGN KEY (id_shop) REFERENCES shop (id)  ON DELETE CASCADE
);