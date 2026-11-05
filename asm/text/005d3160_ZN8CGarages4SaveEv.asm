.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CSaveGarage24CopyGarageIntoSaveGarageEP7CGarage:near
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN8CGarages10NoRespraysE:byte
extern _ZN8CGarages10NumGaragesE:byte
extern _ZN8CGarages12BombsAreFreeE:byte
extern _ZN8CGarages13CarsCollectedE:byte
extern _ZN8CGarages15RespraysAreFreeE:byte
extern _ZN8CGarages16aCarsInSafeHouseE:byte
extern _ZN8CGarages17BankVansCollectedE:byte
extern _ZN8CGarages17CarTypesCollectedE:byte
extern _ZN8CGarages19LastTimeHelpMessageE:byte
extern _ZN8CGarages19PoliceCarsCollectedE:byte
extern _ZN8CGarages29CloseHideOutGaragesBeforeSaveEv:near
extern _ZN8CGarages8aGaragesE:byte
extern unk_96acd8:byte
public _ZN8CGarages4SaveEv
public loc_5d31c6
public loc_5d31f1
public loc_5d31f8
public loc_5d3230
public loc_5d3259
.text segment byte public use32 'CODE'
_ZN8CGarages4SaveEv:
sub esp, 050h
push esi
push edi
call near ptr _ZN8CGarages29CloseHideOutGaragesBeforeSaveEv
push 4
push offset _ZN8CGarages10NumGaragesE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 1
push offset _ZN8CGarages12BombsAreFreeE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 1
push offset _ZN8CGarages15RespraysAreFreeE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 1
push offset _ZN8CGarages10NoRespraysE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 4
push offset _ZN8CGarages13CarsCollectedE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 4
push offset _ZN8CGarages17BankVansCollectedE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
push 4
push offset _ZN8CGarages19PoliceCarsCollectedE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 038h
mov esi, offset _ZN8CGarages17CarTypesCollectedE
loc_5d31c6:
push 4
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esi, 4
add esp, 8
cmp esi, offset _ZN8CGarages19PoliceCarsCollectedE
jl short loc_5d31c6
push ebx
push 4
push offset _ZN8CGarages19LastTimeHelpMessageE
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
mov ebx, offset _ZN8CGarages16aCarsInSafeHouseE
loc_5d31f1:
mov esi, ebx
mov edi, 014h
loc_5d31f8:
push 040h
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
add esi, 0100h
dec edi
jne short loc_5d31f8
add ebx, 040h
cmp ebx, offset unk_96acd8
jl short loc_5d31f1
mov eax, dword ptr ds:[_ZN8CGarages10NumGaragesE]
xor esi, esi
test eax, eax
pop ebx
jbe short loc_5d3259
mov edi, offset _ZN8CGarages8aGaragesE
jmp short loc_5d3230
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5d3230:
push edi
lea ecx, [esp + 0Ch]
call near ptr _ZN11CSaveGarage24CopyGarageIntoSaveGarageEP7CGarage
lea eax, [esp + 8]
push 050h
push eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov eax, dword ptr ds:[_ZN8CGarages10NumGaragesE]
add esp, 8
inc esi
add edi, 0D8h
cmp esi, eax
jb short loc_5d3230
loc_5d3259:
pop edi
mov al, 1
pop esi
add esp, 050h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
