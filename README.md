# Movies Application Backend

## Application Functionality & Endpoints

This backend provides a RESTful API for managing movies, actors, filming locations, and reviews. It supports importing data from CSV files , After the import finishes, the application sends an email to the user indicating whether the import was successful or failed and searching for actors. The main endpoints are:

- `GET /api/v1/movies` — List all movies with their actors, filming locations, and average review stars.
- `POST /api/v1/movies/import` — Import movies (and related data) from a CSV file.
- `POST /api/v1/reviews/import` — Import reviews from a CSV file.
- `GET /api/v1/actors/search?query=NAME` — Search for actors by name.

## Application Schema & Relationships

The application uses PostgreSQL with the following main tables:

- **movies**: title, description, year, director
- **actors**: name
- **filming_locations**: name, country
- **reviews**: movie_id, user, stars, review
- **movie_actors**: movie_id, actor_id (join table)
- **movie_filming_locations**: movie_id, filming_location_id (join table)

### Relationships
- **Movie ↔ Actors (many-to-many):** A movie can have multiple actors, and an actor can act in multiple movies. This is modeled via the `movie_actors` join table.
- **Movie ↔ Filming Locations (many-to-many):** A movie can be filmed in multiple locations, and a location can be used in multiple movies. This is modeled via the `movie_filming_locations` join table.
- **Movie ↔ Reviews (one-to-many):** Each movie can have many reviews, but each review belongs to one movie.

These relationships reflect real-world connections and enable flexible, efficient queries.

## Main Application Classes

- **Controllers:** Handle API requests and responses (e.g., `MoviesController`, `ReviewsController`, `ActorsController`).
- **Models:** Represent database tables and relationships (e.g., `Movie`, `Actor`, `FilmingLocation`, `Review`).
- **Serializers:** Format JSON output for API responses using ActiveModel::Serializers (e.g., `MovieSerializer`, `ActorSerializer`).
- **Services:** Encapsulate business logic, such as importing movies and reviews from CSV files (e.g., `MoviesImportService`, `ReviewsImportService`).
- **Repositories:** Abstract complex query logic (e.g., `MovieRepository` for fetching movies with average stars).
- **Jobs:** Handle background processing for long-running tasks (e.g., `MoviesImportJob`, `ReviewsImportJob`).

## Why Background Jobs?

Background jobs (using Sidekiq) are used for tasks like importing large CSV files. This prevents blocking API requests and improves user experience by processing heavy tasks asynchronously.

**Import jobs (movies and reviews) are run in the background using Sidekiq for heavy read
To run Sidekiq:
```
bundle exec sidekiq
```

## Used Design Patterns

- **Service Layer:** Keeps business logic out of controllers and models, making code more maintainable and testable.
- **Repository Pattern:** Centralizes complex query logic, separating it from models and controllers.
- **Serializer Pattern:** Controls the structure and content of API responses, ensuring only relevant data is exposed.

## Running the Application

1. Start the Rails server:
   ```
   rails server
   ```
2. Start the Sidekiq server (in a separate terminal):
   ```
   bundle exec sidekiq
   ```

## Running RSpec Tests

To run the test suite:
```
bundle exec rspec
```

## Data Validations

### Import Validations
- When importing movies or reviews from CSV files, the application validates that all required columns are present in the file. If any required columns are missing, the import is aborted and an error is reported to the user.
- For movies, required columns include: Movie, Description, Year, Director, Actor, Filming location, Country.
- For reviews, required columns include: Movie, User, Stars, Review.

### Model Validations
- The application enforces model-level validations to ensure data integrity, such as:
  - Presence of required fields (e.g., movie title, actor name, review stars).
  - Uniqueness of actor names (case-insensitive).
  - Valid associations (e.g., reviews must belong to a valid movie).

These validations help prevent invalid or incomplete data from being saved to the database, ensuring the reliability of the application's data.

## Indexing and Search Optimization

- The application uses database indexes to speed up queries, especially for searching and ensuring uniqueness.
- A case-insensitive unique index is added to the actors' names to prevent duplicate entries regardless of letter case.
- The `pg_trgm` PostgreSQL extension is enabled and a trigram GIN index is created on the actors' name field. This allows for fast and efficient fuzzy (ILIKE) searches, such as partial or typo-tolerant actor name lookups.
- Indexes are also added to foreign keys and join tables to optimize traversing relationships between movies, actors, filming locations, and reviews.

These optimizations ensure that the application remains performant even as the dataset grows, especially for search and relationship traversal operations.

## Avoiding N+1 Queries

To ensure efficient database access and avoid the N+1 query problem, the application uses eager loading with `includes` when fetching records with their associations. For example, when listing movies, actors and filming locations are loaded in a single query per association, rather than one query per movie. This significantly reduces the number of database queries and improves performance, especially when returning large datasets through the API.

---
For more details, see the code and comments in the respective service, repository, and serializer files.
