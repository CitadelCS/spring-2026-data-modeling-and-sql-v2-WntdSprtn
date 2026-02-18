INSERT INTO library.publisher (publisher_name, address, phone)
VALUES
    ('Penguin Books', '123 Penguin Lane, NY', '111-111-1111'),
    ('HarperCollins', '456 Harper St, CA', '222-222-2222'),
    ('O''Reilly Media', '789 Tech Ave, CA', '333-333-3333');

INSERT INTO library.library_branch (branch_name, address)
VALUES
    ('Central Branch', '100 Main St'),
    ('West Branch', '200 West St'),
    ('East Branch', '300 East St');

INSERT INTO library.borrower (borrower_name, address, phone)
VALUES
    ('Alice Johnson', '10 Apple Rd', '444-111-0000'),
    ('Bob Smith', '20 Orange Rd', '444-222-0000'),
    ('Carol Davis', '30 Banana Rd', '444-333-0000');

INSERT INTO library.book (title, publisher_name)
VALUES
    ('Database Systems', 'Penguin Books'),
    ('Learning SQL', 'O''Reilly Media'),
    ('Advanced Programming', 'HarperCollins');

INSERT INTO library.book_authors (book_id, author_name)
VALUES
    (1, 'John Author'),
    (2, 'Jane Writer'),
    (3, 'Sam Developer');

INSERT INTO library.book_copies (book_id, branch_id, no_of_copies)
VALUES
    (1, 1, 5),
    (2, 2, 3),
    (3, 3, 4);

INSERT INTO library.book_loans (book_id, branch_id, card_no, date_out, due_date)
VALUES
    (1, 1, 1, '2026-02-01', '2026-02-15'),
    (2, 2, 2, '2026-02-05', '2026-02-19'),
    (3, 3, 3, '2026-02-10', '2026-02-24');

-- TRUNCATE library.book_loans,
--     library.book_copies,
--     library.book_authors,
--     library.book,
--     library.borrower,
--     library.library_branch,
--     library.publisher
--     RESTART IDENTITY CASCADE;
