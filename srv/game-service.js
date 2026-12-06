const cds = require('@sap/cds')

module.exports = class GameService extends cds.ApplicationService {
  init() {
    const { Student } = this.entities

    // Controle bij het opslaan van een student: maximaal 5 favoriete games
    this.before('SAVE', Student, (req) => {
      const favos = req.data.to_favos || []
      if (favos.length > 5)
        req.error(400, `Een student mag maximaal 5 favoriete games hebben (nu ${favos.length}).`)
    })

    return super.init()
  }
}
