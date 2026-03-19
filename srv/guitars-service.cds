using { com.guitarstutorial as db } from '../db/schema';

service CatalogService {
  entity Guitars        as projection on db.Guitars;
  entity Genres         as projection on db.Genres;
  entity Guitars_Genres as projection on db.Guitars_Genres;
}