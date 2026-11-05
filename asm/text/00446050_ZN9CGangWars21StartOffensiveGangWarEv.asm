.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GangVehicle:byte
extern PctTerritoriesOwnedsBeforeWar:byte
extern TheText:byte
extern _Z15FindPlayerCoorsi:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CGangWars11ProvocationE:byte
extern _ZN9CGangWars11TimeStartedE:byte
extern _ZN9CGangWars11WarFerocityE:byte
extern _ZN9CGangWars15ClearTheStreetsEv:near
extern _ZN9CGangWars16bTrainingMissionE:byte
extern _ZN9CGangWars16pZoneToFightOverE:byte
extern _ZN9CGangWars17TellGangMembersToEi:near
extern _ZN9CGangWars20pZoneInfoToFightOverE:byte
extern _ZN9CGangWars25CoorsOfPlayerAtStartOfWarE:byte
extern _ZN9CGangWars26CanPlayerStartAGangWarHereEP9CZoneInfo:near
extern _ZN9CGangWars31TerritoryUnderControlPercentageE:byte
extern _ZN9CGangWars5Gang1E:byte
extern _ZN9CGangWars5Gang2E:byte
extern _ZN9CGangWars5StateE:byte
extern _ZN9CGangWars6State2E:byte
extern _ZN9CMessages10AddMessageEPKcPtjtb:near
extern _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_:near
extern _ZN9CTheZones11GetZoneInfoEPK7CVectorPP5CZone:near
extern aGw_prov:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858ee8:byte
extern unk_96abc0:byte
extern unk_96abc4:byte
public _ZN9CGangWars21StartOffensiveGangWarEv
public loc_4460d3
public loc_4460d8
public loc_4460f9
public loc_446109
public loc_44612a
public loc_44613a
public loc_44615b
public loc_44616b
public loc_44618c
public loc_44619c
public loc_4461bd
public loc_4461cd
public loc_4461ee
public loc_4461fe
public loc_44621f
public loc_44622f
public loc_446250
public loc_446260
public loc_44627f
public loc_446315
public loc_44634a
public loc_446367
public loc_446376
public loc_446394
public loc_4463e2
public loc_4463ec
.text segment byte public use32 'CODE'
_ZN9CGangWars21StartOffensiveGangWarEv:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
lea eax, [esp + 010h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
mov ecx, dword ptr [eax]
mov dword ptr ds:[_ZN9CGangWars25CoorsOfPlayerAtStartOfWarE], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_96abc0], edx
mov eax, dword ptr [eax + 8]
push offset _ZN9CGangWars16pZoneToFightOverE
push offset _ZN9CGangWars25CoorsOfPlayerAtStartOfWarE
mov dword ptr ds:[unk_96abc4], eax
call near ptr _ZN9CTheZones11GetZoneInfoEPK7CVectorPP5CZone
mov ecx, dword ptr ds:[_ZN9CGangWars31TerritoryUnderControlPercentageE]
mov edi, eax
push edi
mov dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE], edi
mov dword ptr ds:[PctTerritoriesOwnedsBeforeWar], ecx
call near ptr _ZN9CGangWars26CanPlayerStartAGangWarHereEP9CZoneInfo
add esp, 014h
test al, al
je near ptr loc_4463e2
movzx ebx, byte ptr [edi]
xor esi, esi
xor ebp, ebp
test ebx, ebx
jle short loc_4460d3
mov edx, dword ptr ds:[_ZN9CGangWars5Gang1E]
xor eax, eax
mov dword ptr ds:[_ZN9CGangWars5Gang2E], edx
mov dword ptr ds:[_ZN9CGangWars5Gang1E], eax
movzx esi, byte ptr [edi]
jmp short loc_4460d8
loc_4460d3:
mov eax, dword ptr ds:[_ZN9CGangWars5Gang1E]
loc_4460d8:
movzx ecx, byte ptr [edi + 2]
add ebx, ecx
cmp ecx, esi
jle short loc_4460f9
mov dword ptr ds:[_ZN9CGangWars5Gang2E], eax
mov eax, 2
mov ebp, esi
mov dword ptr ds:[_ZN9CGangWars5Gang1E], eax
movzx esi, byte ptr [edi + 2]
jmp short loc_446109
loc_4460f9:
test ecx, ecx
jle short loc_446109
mov ebp, ecx
mov dword ptr ds:[_ZN9CGangWars5Gang2E], 2
loc_446109:
movzx ecx, byte ptr [edi + 3]
add ebx, ecx
cmp ecx, esi
jle short loc_44612a
mov dword ptr ds:[_ZN9CGangWars5Gang2E], eax
mov eax, 3
mov ebp, esi
mov dword ptr ds:[_ZN9CGangWars5Gang1E], eax
movzx esi, byte ptr [edi + 3]
jmp short loc_44613a
loc_44612a:
cmp ecx, ebp
jle short loc_44613a
mov ebp, ecx
mov dword ptr ds:[_ZN9CGangWars5Gang2E], 3
loc_44613a:
movzx ecx, byte ptr [edi + 4]
add ebx, ecx
cmp ecx, esi
jle short loc_44615b
mov dword ptr ds:[_ZN9CGangWars5Gang2E], eax
mov eax, 4
mov ebp, esi
mov dword ptr ds:[_ZN9CGangWars5Gang1E], eax
movzx esi, byte ptr [edi + 4]
jmp short loc_44616b
loc_44615b:
cmp ecx, ebp
jle short loc_44616b
mov ebp, ecx
mov dword ptr ds:[_ZN9CGangWars5Gang2E], 4
loc_44616b:
movzx ecx, byte ptr [edi + 5]
add ebx, ecx
cmp ecx, esi
jle short loc_44618c
mov dword ptr ds:[_ZN9CGangWars5Gang2E], eax
mov eax, 5
mov ebp, esi
mov dword ptr ds:[_ZN9CGangWars5Gang1E], eax
movzx esi, byte ptr [edi + 5]
jmp short loc_44619c
loc_44618c:
cmp ecx, ebp
jle short loc_44619c
mov ebp, ecx
mov dword ptr ds:[_ZN9CGangWars5Gang2E], 5
loc_44619c:
movzx ecx, byte ptr [edi + 6]
add ebx, ecx
cmp ecx, esi
jle short loc_4461bd
mov dword ptr ds:[_ZN9CGangWars5Gang2E], eax
mov eax, 6
mov ebp, esi
mov dword ptr ds:[_ZN9CGangWars5Gang1E], eax
movzx esi, byte ptr [edi + 6]
jmp short loc_4461cd
loc_4461bd:
cmp ecx, ebp
jle short loc_4461cd
mov ebp, ecx
mov dword ptr ds:[_ZN9CGangWars5Gang2E], 6
loc_4461cd:
movzx ecx, byte ptr [edi + 7]
add ebx, ecx
cmp ecx, esi
jle short loc_4461ee
mov dword ptr ds:[_ZN9CGangWars5Gang2E], eax
mov eax, 7
mov ebp, esi
mov dword ptr ds:[_ZN9CGangWars5Gang1E], eax
movzx esi, byte ptr [edi + 7]
jmp short loc_4461fe
loc_4461ee:
cmp ecx, ebp
jle short loc_4461fe
mov ebp, ecx
mov dword ptr ds:[_ZN9CGangWars5Gang2E], 7
loc_4461fe:
movzx ecx, byte ptr [edi + 8]
add ebx, ecx
cmp ecx, esi
jle short loc_44621f
mov dword ptr ds:[_ZN9CGangWars5Gang2E], eax
mov eax, 8
mov ebp, esi
mov dword ptr ds:[_ZN9CGangWars5Gang1E], eax
movzx esi, byte ptr [edi + 8]
jmp short loc_44622f
loc_44621f:
cmp ecx, ebp
jle short loc_44622f
mov ebp, ecx
mov dword ptr ds:[_ZN9CGangWars5Gang2E], 8
loc_44622f:
movzx ecx, byte ptr [edi + 9]
add ebx, ecx
cmp ecx, esi
jle short loc_446250
mov dword ptr ds:[_ZN9CGangWars5Gang2E], eax
mov eax, 9
mov ebp, esi
mov dword ptr ds:[_ZN9CGangWars5Gang1E], eax
movzx esi, byte ptr [edi + 9]
jmp short loc_446260
loc_446250:
cmp ecx, ebp
jle short loc_446260
mov ebp, ecx
mov dword ptr ds:[_ZN9CGangWars5Gang2E], 9
loc_446260:
test ebx, ebx
mov dword ptr ds:[_ZN9CGangWars11ProvocationE], 0
jle near ptr loc_4463ec
test eax, eax
je short loc_44627f
cmp eax, 2
jne near ptr loc_4463ec
loc_44627f:
mov eax, dword ptr ds:[_ZN9CGangWars6State2E]
test eax, eax
jne near ptr loc_4463ec
push 1
push 1
push 01194h
push offset aGw_prov
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
xor edi, edi
push edi
push -1
push -1
push -1
push -1
push -1
push -1
push offset aGw_prov
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages23AddToPreviousBriefArrayEPKcPtiiiiiiS2_
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 020h
mov dword ptr ds:[_ZN9CGangWars11TimeStartedE], eax
mov dword ptr ds:[_ZN9CGangWars5StateE], 1
call near ptr _ZN9CGangWars15ClearTheStreetsEv
mov eax, 088888889h
imul ebx
add edx, ebx
sar edx, 3
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
cmp edx, 2
mov dword ptr ds:[_ZN9CGangWars11WarFerocityE], 2
jg short loc_446315
mov dword ptr ds:[_ZN9CGangWars11WarFerocityE], edx
loc_446315:
push 0B5h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 5
jp short loc_446367
fld dword ptr ds:[_ZN9CGangWars31TerritoryUnderControlPercentageE]
fcomp dword ptr ds:[unk_858ee8]
fnstsw ax
test ah, 041h
jp short loc_44634a
mov dword ptr ds:[_ZN9CGangWars11WarFerocityE], edi
jmp short loc_446367
loc_44634a:
fld dword ptr ds:[_ZN9CGangWars31TerritoryUnderControlPercentageE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 1
jne short loc_446367
mov dword ptr ds:[_ZN9CGangWars11WarFerocityE], 5
loc_446367:
mov al, byte ptr ds:[_ZN9CGangWars16bTrainingMissionE]
test al, al
je short loc_446376
mov dword ptr ds:[_ZN9CGangWars11WarFerocityE], edi
loc_446376:
mov eax, 055555556h
imul ebp
mov eax, edx
shr eax, 01Fh
add edx, eax
cmp esi, edx
jle short loc_446394
mov ecx, dword ptr ds:[_ZN9CGangWars5Gang1E]
mov dword ptr ds:[_ZN9CGangWars5Gang2E], ecx
loc_446394:
push edi
call near ptr _ZN9CGangWars17TellGangMembersToEi
mov eax, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
mov dl, byte ptr [eax + 0Fh]
add esp, 4
and dl, 0DFh
or dl, 040h
mov byte ptr [eax + 0Fh], dl
mov eax, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
mov byte ptr [eax + 0Bh], 0FFh
mov ecx, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
mov byte ptr [ecx + 0Ch], 0
mov edx, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
mov byte ptr [edx + 0Dh], 0
mov eax, dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE]
mov byte ptr [eax + 0Eh], 0A0h
mov dword ptr ds:[GangVehicle], edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_4463e2:
mov dword ptr ds:[_ZN9CGangWars11ProvocationE], 0
loc_4463ec:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
