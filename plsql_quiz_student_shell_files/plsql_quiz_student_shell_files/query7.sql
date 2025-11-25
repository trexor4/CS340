-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 
-- Copied from /OR/ Adapted from /OR/ Based on 
-- (Explain degree of originality)
-- Source URL: 
-- If AI tools were used:
-- (Explain the use of tools and include a summary of the prompts submitted to the AI tool)


-- Leave the following query code untouched
DROP PROCEDURE  IF EXISTS sp_modify_cert_table;
DELIMITER //

-- ------- Write your code below this line -----------
CREATE PROCEDURE sp_modify_cert_table()
BEGIN
    DECLARE col_count INT DEFAULT 0;

    -- Check information_schema to see if cert_total exists (for MySQL versions without ADD COLUMN IF NOT EXISTS)
    SELECT COUNT(*) INTO col_count
    FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'bsg_cert'
      AND COLUMN_NAME = 'cert_total';

    IF col_count = 0 THEN
        ALTER TABLE bsg_cert ADD COLUMN cert_total INT DEFAULT 0;
    END IF;

    -- Initialize all values to zero
    UPDATE bsg_cert SET cert_total = 0;
END //


-- ------- Do not alter query code below this line -----------
DELIMITER ;
