.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CSaveGarage25CopyGarageOutOfSaveGarageEP7CGarage:near
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN8CGarages10NoRespraysE:byte
extern _ZN8CGarages10NumGaragesE:byte
extern _ZN8CGarages12BombsAreFreeE:byte
extern _ZN8CGarages13CarsCollectedE:byte
extern _ZN8CGarages14MessageEndTimeE:byte
extern _ZN8CGarages15RespraysAreFreeE:byte
extern _ZN8CGarages16MessageStartTimeE:byte
extern _ZN8CGarages16aCarsInSafeHouseE:byte
extern _ZN8CGarages17BankVansCollectedE:byte
extern _ZN8CGarages17CarTypesCollectedE:byte
extern _ZN8CGarages19LastTimeHelpMessageE:byte
extern _ZN8CGarages19PoliceCarsCollectedE:byte
extern _ZN8CGarages19bCamShouldBeOutsideE:byte
extern _ZN8CGarages29CloseHideOutGaragesBeforeSaveEv:near
extern _ZN8CGarages8aGaragesE:byte
extern unk_96acd8:byte
public _ZN8CGarages4LoadEv
public loc_5d32d7
public loc_5d3301
public loc_5d3308
public loc_5d3340
public loc_5d3369
.text segment byte public use32 'CODE'
_ZN8CGarages4LoadEv:
sub esp, 050h
push ebx
push esi
push edi
call near ptr _ZN8CGarages29CloseHideOutGaragesBeforeSaveEv
push 4
push offset _ZN8CGarages10NumGaragesE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 1
push offset _ZN8CGarages12BombsAreFreeE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 1
push offset _ZN8CGarages15RespraysAreFreeE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 1
push offset _ZN8CGarages10NoRespraysE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 4
push offset _ZN8CGarages13CarsCollectedE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 4
push offset _ZN8CGarages17BankVansCollectedE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 4
push offset _ZN8CGarages19PoliceCarsCollectedE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 038h
mov esi, offset _ZN8CGarages17CarTypesCollectedE
loc_5d32d7:
push 4
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esi, 4
add esp, 8
cmp esi, offset _ZN8CGarages19PoliceCarsCollectedE
jl short loc_5d32d7
push 4
push offset _ZN8CGarages19LastTimeHelpMessageE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
mov ebx, offset _ZN8CGarages16aCarsInSafeHouseE
loc_5d3301:
mov esi, ebx
mov edi, 014h
loc_5d3308:
push 040h
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
add esi, 0100h
dec edi
jne short loc_5d3308
add ebx, 040h
cmp ebx, offset unk_96acd8
jl short loc_5d3301
mov eax, dword ptr ds:[_ZN8CGarages10NumGaragesE]
xor ebx, ebx
xor esi, esi
cmp eax, ebx
jbe short loc_5d3369
mov edi, offset _ZN8CGarages8aGaragesE
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5d3340:
lea eax, [esp + 0Ch]
push 050h
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
push edi
lea ecx, [esp + 010h]
call near ptr _ZN11CSaveGarage25CopyGarageOutOfSaveGarageEP7CGarage
mov eax, dword ptr ds:[_ZN8CGarages10NumGaragesE]
inc esi
add edi, 0D8h
cmp esi, eax
jb short loc_5d3340
loc_5d3369:
pop edi
pop esi
mov dword ptr ds:[_ZN8CGarages14MessageEndTimeE], ebx
mov dword ptr ds:[_ZN8CGarages16MessageStartTimeE], ebx
mov byte ptr ds:[_ZN8CGarages19bCamShouldBeOutsideE], bl
mov al, 1
pop ebx
add esp, 050h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
