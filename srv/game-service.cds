using {sap.igdbfe.cap as my} from '../db/schema';

service GameService {
  entity Game @readonly as projection on my.Game;
  entity Student        as projection on my.Student;
  entity FavoriteGame   as projection on my.FavoriteGame;

  // lijstjes zonder dubbels, voor de keuzelijsten (filters)
  @readonly @cds.redirection.target: false entity Genres    as select from my.Game distinct { key Genre };
  @readonly @cds.redirection.target: false entity Platforms as select from my.Game distinct { key Platform };
}
