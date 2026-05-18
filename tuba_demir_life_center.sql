CREATE TABLE membership_packages(
   id SERIAL PRIMARY KEY,
   name VARCHAR(50),
   price NUMERIC(10,2),
   duration_days INT
);

CREATE TYPE gender_type AS ENUM ('male','female');
CREATE TABLE members(
   id SERIAL PRIMARY KEY,
   package_id INT,
   first_name VARCHAR(50)NOT NULL,
   last_name VARCHAR(50) NOT NULL,
   gender gender_type,
   email VARCHAR(100) UNIQUE,
   phone VARCHAR(100) UNIQUE,
   join_date DATE DEFAULT CURRENT_DATE,

   CONSTRAINT fk_members_packages
      FOREIGN KEY (package_id)
	  REFERENCES membership_packages(id)
);

CREATE TABLE member_attendence(
   id SERIAL PRIMARY KEY,
   member_id INT NOT NULL,
   check_in_time TIMESTAMPTZ,
   check_out_time TIMESTAMPTZ,

   CONSTRAINT fk_attendence_member 
      FOREIGN KEY (member_id)
	  REFERENCES members(id)
	  ON DELETE CASCADE
      
);

CREATE TABLE instructors(
   id SERIAL PRIMARY KEY,
   first_name VARCHAR(50) NOT NULL,
   last_name VARCHAR(50) NOT NULL,
   gender gender_type,
   email VARCHAR(100) UNIQUE,
   phone VARCHAR(100) UNIQUE
   
);

CREATE TYPE class_category_type AS ENUM ('yoga','pilates','cardio','fitness');
CREATE TABLE classes (
   id SERIAL PRIMARY KEY,
   category class_category_type NOT NULL,
   description TEXT,
   capacity INTEGER,
   base_price NUMERIC (10,2) NOT NULL DEFAULT 0.00 
   
);

CREATE TABLE schedules(
   id SERIAL PRIMARY KEY,
   instructor_id INTEGER NOT NULL,
   class_id INTEGER NOT NULL,
   start_time TIMESTAMPTZ NOT NULL ,
   end_time TIMESTAMPTZ NOT NULL,
   room_number VARCHAR(20),
   
   CONSTRAINT fk_schedules_instructors
      FOREIGN KEY(instructor_id)
      REFERENCES instructors(id),
	  
   CONSTRAINT fk_schedules_classes
      FOREIGN KEY (class_id)
	  REFERENCES classes(id)
   
);

CREATE TYPE status_options AS ENUM ('pending', 'paid', 'cancelled');

CREATE TABLE instructor_commissions(
   id SERIAL PRIMARY KEY,
   instructor_id INTEGER NOT NULL,
   schedule_id INTEGER NOT NULL,
   base_amount NUMERIC(10, 2) NOT NULL,
   commission_rate NUMERIC(5,2) NOT NULL,
   final_amount NUMERIC (10, 2) NOT NULL,
   payment_status status_options DEFAULT 'pending',

   CONSTRAINT fk_commissions_schedules
       FOREIGN KEY (schedule_id)
	   REFERENCES schedules(id),

   CONSTRAINT fk_commissions_instructors
       FOREIGN KEY (instructor_id)
       REFERENCES instructors(id)
);

CREATE TYPE expenses_category_options AS ENUM (
    'rent',
	'utilities',
	'equipment',
	'supplies',
	'marketing',
	'others'
);

CREATE TABLE expenses(
   id SERIAL PRIMARY KEY,
   category expenses_category_options NOT NULL,
   title VARCHAR(100) NOT NULL,
   amount NUMERIC(10,2),
   expense_date DATE DEFAULT CURRENT_DATE,
   payment_status status_options DEFAULT 'pending',
   description TEXT,
   created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
   
   
CREATE TYPE status_type AS ENUM ('Active','Broken','Under Maintenance');
CREATE TABLE equipment(
   id SERIAL PRIMARY KEY,
   name VARCHAR(100) NOT NULL,
   brand VARCHAR(50),
   purchase_date DATE,
   location VARCHAR(50),
   status status_type DEFAULT 'Active'
);

CREATE TYPE maintenance_category AS ENUM ('Routine','Repair','Replacement');
CREATE TABLE maintenance_logs(
   id SERIAL PRIMARY KEY,
   equipment_id INT NOT NULL,
   maintenance_date DATE,
   type maintenance_category,
   description TEXT,
   cost NUMERIC (10,2) DEFAULT 0.00,
   
   
   CONSTRAINT fk_maintanance_equipment 
      FOREIGN KEY (equipment_id)
	  REFERENCES equipment(id)
	  ON DELETE CASCADE
);

