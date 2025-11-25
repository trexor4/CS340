-- Note: Only use single-line comments in this file.

-- Citation for the following code:
-- Date: 
-- Copied from /OR/ Adapted from /OR/ Based on 
-- (Explain degree of originality)
-- Source URL: 
-- If AI tools were used:
-- (Explain the use of tools and include a summary of the prompts submitted to the AI tool)


-- Leave the following query code untouched
DROP PROCEDURE IF EXISTS sp_update_person_homeworld;
DELIMITER //

-- ------- Write your code below this line -----------
CREATE PROCEDURE sp_update_person_homeworld(
    DECLARE world_id INT;
    DECLARE cnt INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT -99 AS result;
    END;

    START TRANSACTION;

    -- Use a labeled block so we can LEAVE early on validation failures
    update_block: BEGIN

        -- Handle NULL input (allow clearing the homeworld)
        IF myworld IS NULL THEN
            UPDATE bsg_people SET homeworld = NULL WHERE id = person_id;

        ELSE
            -- Check if myworld is an integer string (treat as planet id)
            IF myworld REGEXP '^[0-9]+$' THEN
                SET world_id = CAST(myworld AS UNSIGNED);

                -- Verify planet exists
                SELECT COUNT(*) INTO cnt FROM bsg_planets WHERE id = world_id;
                IF cnt = 0 THEN
                    ROLLBACK;
                    SELECT -99 AS result;
                    LEAVE update_block;
                END IF;

                -- Perform update using numeric id
                UPDATE bsg_people SET homeworld = world_id WHERE id = person_id;

            ELSE
                -- myworld is assumed to be a planet name
                SELECT COUNT(*) INTO cnt FROM bsg_planets WHERE name = myworld;
                IF cnt = 0 THEN
                    ROLLBACK;
                    SELECT -99 AS result;
                    LEAVE update_block;
                END IF;

                SELECT id INTO world_id FROM bsg_planets WHERE name = myworld LIMIT 1;
                UPDATE bsg_people SET homeworld = world_id WHERE id = person_id;
            END IF;
        END IF;

        -- Return the updated person's details
        SELECT 
            p.fname,
            p.lname,
            CASE WHEN p.age IS NULL THEN 'NULL' ELSE CAST(p.age AS CHAR) END as age,
            CASE WHEN pl.name IS NULL THEN 'NULL' ELSE pl.name END as homeworld
        FROM bsg_people p
        LEFT JOIN bsg_planets pl ON p.homeworld = pl.id
        WHERE p.id = person_id;

        COMMIT;
    END update_block;
    LEFT JOIN bsg_planets pl ON p.homeworld = pl.id
    WHERE p.id = person_id;
    
    COMMIT;
END //


-- ------- Do not alter query code below this line -----------
DELIMITER ;