accessing
configurationSettings
	"PostgreSQL proconfig entries, each a name=value string."

	^ configurationSettings ifNil: [ #(  ) ]