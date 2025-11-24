-- Create types table
CREATE TABLE types (
  type_id SERIAL PRIMARY KEY,
  type VARCHAR NOT NULL
);

-- Insert types
INSERT INTO types(type) VALUES ('metal'), ('nonmetal'), ('metalloid');

-- Add type_id column to properties
ALTER TABLE properties ADD COLUMN type_id INT;
