-- Find the actor_id, first_name, last_name and total_combined_film_length of Drama films for every actor.
-- That is the result should list the names of all of the actors(even if an actor has not been in any Drama films)
-- and the total length of Drama films they have been in.
-- Look at the category table to figure out how to filter data for Drama films.
-- Order your results by all the actors first_name in ascending order.

-- Put query for Q3 here

select actor.actor_id, actor.first_name, actor.last_name,
COALESCE(SUM(CASE WHEN category.name = 'Drama' THEN film.length ELSE NULL END), 0) as total_combined_film_length
from actor
left join film_actor on actor.actor_id = film_actor.actor_id
left join film on film_actor.film_id = film.film_id
left join film_category on film.film_id = film_category.film_id
left join category on film_category.category_id = category.category_id
group by actor.actor_id, actor.first_name, actor.last_name
order by actor.first_name asc;
