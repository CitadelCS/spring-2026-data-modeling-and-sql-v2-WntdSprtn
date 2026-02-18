CREATE SCHEMA IF NOT EXISTS library;

CREATE TABLE IF NOT EXISTS library.book(
    book_id serial PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    publisher_name VARCHAR(255) NOT NULL,
    FOREIGN KEY (publisher_name)
        REFERENCES library.publisher(publisher_name)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS library.book_authors(
    book_id INT NOT NULL,
    author_name VARCHAR(255) NOT NULL,
    PRIMARY KEY(book_id, author_name),
    FOREIGN KEY(book_id)
        REFERENCES library.book(book_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS library.publisher(
    publisher_name VARCHAR(255) PRIMARY KEY,
    address VARCHAR(255) NOT NULL,
    phone VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS library.book_copies(
    book_id INT NOT NULL,
    branch_id INT NOT NULL,
    PRIMARY KEY(book_id, branch_id),
    FOREIGN KEY(book_id)
        REFERENCES library.book(book_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY(branch_id)
        REFERENCES library.library_branch(branch_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    no_of_copies INT NOT NULL CHECK (no_of_copies >=0)
);

CREATE TABLE IF NOT EXISTS library.book_loans(
    book_id INT NOT NULL,
    branch_id INT NOT NULL,
    card_no INT NOT NULL,
    date_out DATE NOT NULL,
    due_date DATE NOT NULL,
    PRIMARY KEY(book_id, branch_id, card_no),
    FOREIGN KEY(book_id)
        REFERENCES library.book(book_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY(branch_id)
        REFERENCES library.library_branch(branch_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY(card_no)
        REFERENCES library.borrower(card_no)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS library.library_branch(
    branch_id serial PRIMARY KEY,
    branch_name VARCHAR(255) NOT NULL,
    address VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS library.borrower(
    card_no serial PRIMARY KEY,
    borrower_name VARCHAR(255) NOT NULL,
    address VARCHAR(255) NOT NULL,
    phone VARCHAR (255) NOT NULL
);