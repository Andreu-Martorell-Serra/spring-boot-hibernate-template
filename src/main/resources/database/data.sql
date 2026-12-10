INSERT INTO example (id, name, description)
VALUES
    (1, 'Sample 1', 'Initial data for testing the application'),
    (2, 'Sample 2', 'Replace this sample data with your own')
ON DUPLICATE KEY UPDATE
    name = VALUES(name),
    description = VALUES(description);