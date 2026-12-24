Scriptname SharedStorageForWeapons extends ObjectReference

ObjectReference Property MasterCache Auto

Event OnActivate(ObjectReference akActionRef)
	if akActionRef == Game.GetPlayer()
		BlockActivation(true)
		MasterCache.Activate(Game.GetPlayer())
	EndIf
EndEvent