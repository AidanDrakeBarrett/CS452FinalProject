unit WeaponIndex;

var
  Output: TStringList;

function Initialize: integer;
begin
  Output := TStringList.Create;
  Output.Add('Type,EditorID,FormID,Damage,FireRate,DamagePerSecond,Ammo,Magazine,Weight');
  Result := 0;
end;

function Process(e: IInterface): integer;
var
  RecordType: string;
  damage: double;
  ROF: double;
  DPS: double;
  speed: double;
  delay: double;
  AmmoRecord: IInterface;
  AmmoName: string;
begin
  RecordType := Signature(e);
  
  if (RecordType = 'WEAP') then begin
    damage := GetElementNativeValues(e, 'DNAM\Damage - Base');
    speed := GetElementNativeValues(e, 'DNAM\Speed');
    delay := GetElementNativeValues(e, 'DNAM\Attack Delay');
	ROF := 0;
	DPS := 0;
	AmmoRecord := LinksTo(ElementByPath(e, 'DNAM\Ammo'));
	
	if Assigned(AmmoRecord) then
	  AmmoName := EditorID(AmmoRecord)
	else
	  AmmoName := '';
	
	if (speed > 0) and (delay > 0) then begin
      ROF := speed / delay;
      DPS := ROF * damage;
	end;
	
    Output.Add(
	  RecordType + ',' +
	  GetElementEditValues(e, 'EDID') + ',' +
	  IntToHex(FixedFormID(e), 8) + ',' +
	  FloatToStr(damage) + ',' +
	  FloatToStr(ROF) + ',' +
	  FloatToStr(DPS) + ',' +
	  AmmoName + ',' +
	  GetElementEditValues(e, 'DNAM\Capacity') + ',' +
	  GetElementEditValues(e, 'DNAM\Weight')
    );

  end else if (RecordType = 'OMOD') then
    Output.Add(
      RecordType + ',' +
      GetElementEditValues(e, 'EDID') + ',' +
      IntToHex(FixedFormID(e), 8)
    );

  Result := 0;
end;

function Finalize: integer;
var
  FileName: string;
begin
  FileName := ProgramPath + 'WeaponIndex.csv';
  Output.SaveToFile(FileName);
  AddMessage('Wrote ' + FileName);
  Output.Free;
  Result := 0;
end;

end.