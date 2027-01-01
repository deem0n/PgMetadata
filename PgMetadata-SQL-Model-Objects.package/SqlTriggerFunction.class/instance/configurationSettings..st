accessing
configurationSettings: aCollection

	configurationSettings := aCollection ifNil: [ #(  ) ] ifNotNil: [ aCollection asArray ]