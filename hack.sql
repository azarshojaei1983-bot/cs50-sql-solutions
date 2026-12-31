-- Remove the trigger that logs password updates
DROP TRIGGER log_user_updates;

-- Change admin's password to the hash of "oops!"
UPDATE users
SET password = '982c0381c279d139fd221fce974916e7'
WHERE username = 'admin';

-- Add a false log entry
INSERT INTO user_logs (
    type,
    old_username,
    new_username,
    old_password,
    new_password
)
VALUES (
    'update',
    'admin',
    'admin',
    'e10adc3949ba59abbe56e057f20f883e',
    '44bf025d27eea66336e5c1133c3827f7'
);
