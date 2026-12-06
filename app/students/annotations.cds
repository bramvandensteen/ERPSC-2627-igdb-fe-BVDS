using GameService as service from '../../srv/game-service';

// ---------- Student ----------
annotate service.Student with @odata.draft.enabled;
annotate service.Student with @cds.search: { First_name, Last_name };

annotate service.Student with @(
  UI.HeaderInfo: {
    TypeName      : 'Student',
    TypeNamePlural: 'Studenten',
    TypeImageUrl  : 'sap-icon://employee',
    Title         : { Value: Full_name },
    Description   : { Value: 'Favoriete games van deze student' }
  },
  UI.SelectionFields: [ First_name, Last_name ],
  UI.LineItem: [
    { Value: First_name, Label: 'Voornaam' },
    { Value: Last_name,  Label: 'Achternaam' }
  ],
  UI.FieldGroup #Gegevens: { Data: [
    { Value: First_name, Label: 'Voornaam' },
    { Value: Last_name,  Label: 'Achternaam' }
  ] },
  UI.Facets: [
    { $Type: 'UI.ReferenceFacet', ID: 'Gegevens', Label: 'Gegevens',
      Target: '@UI.FieldGroup#Gegevens' },
    { $Type: 'UI.ReferenceFacet', ID: 'Favorieten', Label: 'Favoriete games',
      Target: 'to_favos/@UI.LineItem' }
  ]
);

annotate service.Student with {
  Student_ID @UI.Hidden;
  Full_name  @title: 'Naam';
  First_name @title: 'Voornaam'   @mandatory;
  Last_name  @title: 'Achternaam' @mandatory;
};

// ---------- Favoriete game (lijn bij een student) ----------
annotate service.FavoriteGame with @(
  UI.HeaderInfo: {
    TypeName      : 'Favoriete game',
    TypeNamePlural: 'Favoriete games',
    Title         : { Value: to_game.Name },
    Description   : { Value: to_game.Genre },
    ImageUrl      : to_game.Cover_url
  },
  UI.LineItem: [
    { Value: to_game.Cover_url,    Label: 'Cover' },
    { Value: Game_ID,              Label: 'Game' },
    { Value: to_game.Genre,        Label: 'Genre' },
    { Value: to_game.Platform,     Label: 'Platform' },
    { Value: to_game.Publisher,    Label: 'Publisher' },
    { Value: to_game.Release_date, Label: 'Uitgebracht' }
  ],
  UI.FieldGroup #Keuze: { Data: [
    { Value: Game_ID, Label: 'Kies een game' }
  ] },
  UI.FieldGroup #Info: { Data: [
    { Value: to_game.Platform,     Label: 'Platform' },
    { Value: to_game.Publisher,    Label: 'Publisher' },
    { Value: to_game.Release_date, Label: 'Uitgebracht' },
    { Value: to_game.Description,  Label: 'Beschrijving' }
  ] },
  UI.Facets: [
    { $Type: 'UI.ReferenceFacet', ID: 'Keuze', Label: 'Game',
      Target: '@UI.FieldGroup#Keuze' },
    { $Type: 'UI.ReferenceFacet', ID: 'Info', Label: 'Over deze game',
      Target: '@UI.FieldGroup#Info' }
  ]
);

annotate service.FavoriteGame with {
  Student_ID @UI.Hidden;
  Game_ID @title: 'Game' @(
    Common.Text: to_game.Name,
    Common.TextArrangement: #TextOnly,
    Common.ValueList: { CollectionPath: 'Game', Parameters: [
      { $Type: 'Common.ValueListParameterInOut',       LocalDataProperty: Game_ID, ValueListProperty: 'Game_ID' },
      { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'Name' },
      { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'Genre' },
      { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'Platform' }
    ] }
  );
};

// ---------- Game (gedeeld met de Games-app) ----------
annotate service.Game with {
  Game_ID      @title: 'ID' @Common.Text: Name @Common.TextArrangement: #TextOnly;
  Name         @title: 'Naam';
  Genre        @title: 'Genre';
  Platform     @title: 'Platform';
  Publisher    @title: 'Publisher';
  Release_date @title: 'Uitgebracht';
  Cover_url    @title: 'Cover' @UI.IsImageURL;
  Description  @title: 'Beschrijving' @UI.MultiLineText;
};
