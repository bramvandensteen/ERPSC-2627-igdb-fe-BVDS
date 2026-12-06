using GameService as service from '../../srv/game-service';

annotate service.Game with @cds.search: { Name, Genre, Platform, Publisher };

annotate service.Game with @(
  UI.HeaderInfo: {
    TypeName      : 'Game',
    TypeNamePlural: 'Games',
    Title         : { Value: Name },
    Description   : { Value: Genre },
    ImageUrl      : Cover_url
  },
  UI.SelectionFields: [ Genre, Platform, Publisher, Release_date ],
  UI.LineItem: [
    { Value: Cover_url },
    { Value: Name },
    { Value: Genre },
    { Value: Platform },
    { Value: Publisher },
    { Value: Release_date }
  ],
  UI.PresentationVariant: {
    SortOrder     : [ { Property: Release_date, Descending: true } ],
    Visualizations: [ '@UI.LineItem' ]
  },
  UI.FieldGroup #Kort: { Data: [
    { Value: Platform },
    { Value: Publisher },
    { Value: Release_date }
  ] },
  UI.FieldGroup #Beschrijving: { Data: [
    { Value: Description, Label: 'Over de game' }
  ] },
  UI.HeaderFacets: [
    { $Type: 'UI.ReferenceFacet', ID: 'Kort', Label: 'In het kort',
      Target: '@UI.FieldGroup#Kort' }
  ],
  UI.Facets: [
    { $Type: 'UI.ReferenceFacet', ID: 'Beschrijving', Label: 'Beschrijving',
      Target: '@UI.FieldGroup#Beschrijving' },
    { $Type: 'UI.ReferenceFacet', ID: 'Fans', Label: 'Studenten met deze favoriet',
      Target: 'to_fans/@UI.LineItem#Fans' }
  ]
);

annotate service.FavoriteGame with @(
  UI.LineItem #Fans: [
    { Value: to_student.First_name, Label: 'Voornaam' },
    { Value: to_student.Last_name,  Label: 'Achternaam' }
  ]
);

// keuzelijsten zonder dubbels voor de filters
annotate service.Game with {
  Genre    @Common.ValueListWithFixedValues
           @Common.ValueList: { CollectionPath: 'Genres', Parameters: [
             { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: Genre, ValueListProperty: 'Genre' } ] };
  Platform @Common.ValueListWithFixedValues
           @Common.ValueList: { CollectionPath: 'Platforms', Parameters: [
             { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: Platform, ValueListProperty: 'Platform' } ] };
};
