namespace com.guitarstutorial;

using { cuid, managed } from '@sap/cds/common';

// cuid agrega el uuid automaticamente en el registro
// managed agrega timestamps y data del user que lo creo/modifico

entity Guitars : cuid, managed {
  name   : String(100);
  price  : Decimal(9,2);
  stock  : Integer;
  genres : Association to many Guitars_Genres on genres.guitar = $self;
}

entity Genres : cuid, managed {
name : String(100);
description : String(500);
guitars : Association to many Guitars_Genres on guitars.genre = $self;
}

// La tabla pivot — une Guitars con Genres
entity Guitars_Genres : cuid {
  guitar : Association to Guitars;
  genre  : Association to Genres;
}