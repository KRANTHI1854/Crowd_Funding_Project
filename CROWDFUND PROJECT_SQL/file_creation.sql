CREATE TABLE location_done (
id BIGINT PRIMARY KEY,
    displayable_name VARCHAR(30),
    type VARCHAR(20),
    name varchar(20),
    state varchar(10),
    short_name varchar(20),
    is_root boolean,
    country varchar(10),
    localized_name varchar(20)
    );
    
CREATE TABLE CREATOR_DONE (
 id BIGINT PRIMARY KEY,
    name TEXT,
    chosen_currency VARCHAR(10)
    );
    
    
    
CREATE TABLE crowdfunding_project (
    id BIGINT PRIMARY KEY,
    state VARCHAR(50),
    name TEXT,
    country VARCHAR(10),
    creator_id BIGINT,
    location_id BIGINT,
    category_id INT,
    goal DECIMAL(15,2),
    pledged DECIMAL(15,2),
    currency VARCHAR(10),
    currency_symbol VARCHAR(10),
    usd_pledged DECIMAL(15,2),
    static_usd_rate DECIMAL(10,6),
    backers_count INT,
    spotlight BOOLEAN,
    staff_pick BOOLEAN,
    blurb TEXT,
    currency_trailing_code BOOLEAN,
    disable_communication BOOLEAN,
    created_date DATE,
    deadline_date DATE,
    updated_at_date DATE,
    state_changed_date DATE,
    successful_date DATE,
    launched_date DATE
);