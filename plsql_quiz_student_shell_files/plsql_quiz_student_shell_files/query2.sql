-- Note: Only use single-line comments in this file.

-- Citation for the following code: 
-- Date: 
-- Copied from /OR/ Adapted from /OR/ Based on 
-- (Explain degree of originality)
-- Source URL: 
-- If AI tools were used: copilot 
-- (Explain the use of tools and include a summary of the prompts submitted to the AI tool)
-- used to explain the table relations to me so that i knew what joins i had to do
-- for the certification title

-- Leave the following query code untouched
DROP VIEW  IF EXISTS v_cert_people;

-- ------- Write your code below this line -----------
CREATE VIEW v_cert_people AS
SELECT 
    -- columns here
    p.title,
    b.fname,
    b.lname,
    c.name AS planet_name
    
FROM 
    -- table here
    `bsg_people` b
JOIN 
    -- table join here
    `bsg_cert_people` cp on b.id = cp.pid
JOIN 
    -- table join here
    `bsg_cert` p on cp.cid = p.id
LEFT JOIN 
    -- table join here
    `bsg_planets` c ON b.homeworld = c.id

ORDER BY 
    -- order by column here
    c.name desc;
