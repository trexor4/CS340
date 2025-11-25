-- Note: Only use single-line comments in this file.

-- Citation for the following code: adam ewert
-- Date: 11/17/2025
-- Copied from /OR/ Adapted from /OR/ Based on 
-- (Explain degree of originality)
-- Source URL: 
-- If AI tools were used: copilot
-- (Explain the use of tools and include a summary of the prompts submitted to the AI tool)
-- tool was asked how you could convert timenow to a time format based on the formatted time
-- variable given and it gave the answer of STR_TO_Date explaining then asked for a function to
-- extract an hour from formatted time and it gave me hour rest of it was self done just needed functions to work

-- Leave the following query code untouched
DROP PROCEDURE IF EXISTS sp_query1;
DELIMITER //

-- ------- Write your code below this line -----------
CREATE PROCEDURE sp_query1 (IN timeNow VARCHAR(4), OUT greeting VARCHAR(50))
BEGIN
    DECLARE current_hour INT;
    DECLARE formatted_time TIME;
    
    -- Validate input format
    IF LENGTH(timeNow) != 4 OR timeNow NOT REGEXP '^[0-2][0-9][0-5][0-9]$' THEN
        SET greeting = 'Invalid time format. Please use HHMM.';
    ELSE
        -- Convert the input timeNow to TIME format
        SET formatted_time = STR_TO_DATE(timeNow, '%H%i');
        
        -- Extract the hour from the formatted time
        SET current_hour = HOUR(formatted_time);
        
        -- Check for valid time range and SET OUTVAR 'greeting' to a string value based on current_hour
        IF current_hour >= 5 AND current_hour < 12 THEN
            SET greeting = 'Good morning';
        ELSEIF current_hour >= 12 AND current_hour < 17 THEN
            SET greeting = 'Good afternoon';
        ELSEIF current_hour >= 17 AND current_hour < 21 THEN
            SET greeting = 'Good evening';
        ELSE
            SET greeting = 'My it''s late, shouldn''t you be in bed?';
        END IF;
    END IF;
END //
-- ------- Do not alter query code below this line -----------
DELIMITER ;