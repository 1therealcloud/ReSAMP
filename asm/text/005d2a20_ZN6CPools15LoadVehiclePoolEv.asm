.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN11CAutomobileC2Eihh:near
extern _ZN13CMonsterTruckC2Eih:near
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN4CBmxC2Eih:near
extern _ZN5CBikeC2Eih:near
extern _ZN5CBoatC2Eih:near
extern _ZN5CHeliC2Eih:near
extern _ZN6CPlaneC2Eih:near
extern _ZN6CTrainC2Eih:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN8CCarCtrl13NumRandomCarsE:byte
extern _ZN8CCarCtrl14UpdateCarCountEP8CVehicleh:near
extern _ZN8CTrailerC2Eih:near
extern _ZN8CVehiclenwEji:near
extern _ZN9CQuadBikeC2Eih:near
extern _eh_handler_5d2a20:near
public _ZN6CPools15LoadVehiclePoolEv
public loc_5d2a60
public loc_5d2aad
public loc_5d2ae6
public loc_5d2b1f
public loc_5d2b5b
public loc_5d2b97
public loc_5d2ba5
public loc_5d2bde
public loc_5d2c17
public loc_5d2c50
public loc_5d2c82
public def_5D2AA6
public loc_5d2ce8
public loc_5d2cea
public loc_5d2d2f
public jpt_5D2AA6
.text segment byte public use32 'CODE'
_ZN6CPools15LoadVehiclePoolEv:
push -1
push offset _eh_handler_5d2a20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
lea eax, [esp + 0Ch]
push 4
push eax
mov dword ptr [esp + 010h], 0
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 014h]
add esp, 8
test eax, eax
db 0Fh,08Eh,0D4h,02h,00h,00h ; jle 0x5d2d2f
push esi
push edi
or edi, 0FFFFFFFFh
loc_5d2a60:
lea ecx, [esp + 0Ch]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
lea edx, [esp + 010h]
push 4
push edx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [esp + 018h]
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 03Ch]
add esp, 01Ch
dec eax
cmp eax, 0Ah
db 0Fh,087h,0Eh,02h,00h,00h ; ja 0x5d2cb4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5d2d40]
dd offset jpt_5D2AA6
loc_5d2aad:
mov edx, dword ptr [esp + 0Ch]
push edx
push 07E8h
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 024h], 0
je near ptr loc_5d2ce8
mov ecx, dword ptr [esp + 8]
push 1
push ecx
mov ecx, eax
call near ptr _ZN5CBoatC2Eih
jmp near ptr loc_5d2cea
loc_5d2ae6:
mov edx, dword ptr [esp + 0Ch]
push edx
push 06ACh
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 024h], 1
je near ptr loc_5d2ce8
mov ecx, dword ptr [esp + 8]
push 1
push ecx
mov ecx, eax
call near ptr _ZN6CTrainC2Eih
jmp near ptr loc_5d2cea
loc_5d2b1f:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0814h
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 024h], 2
je short loc_5d2b97
mov ecx, dword ptr [esp + 8]
push 1
push ecx
mov ecx, eax
call near ptr _ZN5CBikeC2Eih
or byte ptr [eax + 0614h], 010h
jmp near ptr loc_5d2cea
loc_5d2b5b:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0838h
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 024h], 3
je short loc_5d2b97
mov ecx, dword ptr [esp + 8]
push 1
push ecx
mov ecx, eax
call near ptr _ZN4CBmxC2Eih
or byte ptr [eax + 0614h], 010h
jmp near ptr loc_5d2cea
loc_5d2b97:
xor eax, eax
or byte ptr [eax + 0614h], 010h
jmp near ptr loc_5d2cea
loc_5d2ba5:
mov edx, dword ptr [esp + 0Ch]
push edx
push 099Ch
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 024h], 4
je near ptr loc_5d2ce8
mov ecx, dword ptr [esp + 8]
push 1
push ecx
mov ecx, eax
call near ptr _ZN13CMonsterTruckC2Eih
jmp near ptr loc_5d2cea
loc_5d2bde:
mov edx, dword ptr [esp + 0Ch]
push edx
push 09BCh
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 024h], 5
je near ptr loc_5d2ce8
mov ecx, dword ptr [esp + 8]
push 1
push ecx
mov ecx, eax
call near ptr _ZN9CQuadBikeC2Eih
jmp near ptr loc_5d2cea
loc_5d2c17:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0A18h
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 024h], 6
je near ptr loc_5d2ce8
mov ecx, dword ptr [esp + 8]
push 1
push ecx
mov ecx, eax
call near ptr _ZN5CHeliC2Eih
jmp near ptr loc_5d2cea
loc_5d2c50:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0A04h
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 024h], 7
je short loc_5d2ce8
mov ecx, dword ptr [esp + 8]
push 1
push ecx
mov ecx, eax
call near ptr _ZN6CPlaneC2Eih
jmp short loc_5d2cea
loc_5d2c82:
mov edx, dword ptr [esp + 0Ch]
push edx
push 09F4h
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 024h], 8
je short loc_5d2ce8
mov ecx, dword ptr [esp + 8]
push 1
push ecx
mov ecx, eax
call near ptr _ZN8CTrailerC2Eih
jmp short loc_5d2cea
def_5D2AA6:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0988h
call near ptr _ZN8CVehiclenwEji
add esp, 8
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 024h], 9
je short loc_5d2ce8
mov ecx, dword ptr [esp + 8]
push 1
push 1
push ecx
mov ecx, eax
call near ptr _ZN11CAutomobileC2Eihh
jmp short loc_5d2cea
loc_5d2ce8:
xor eax, eax
loc_5d2cea:
mov esi, eax
mov edx, dword ptr [esi]
mov ecx, esi
mov dword ptr [esp + 024h], edi
call dword ptr [edx + 0104h]
mov ecx, dword ptr ds:[_ZN8CCarCtrl13NumRandomCarsE]
dec ecx
push 0
push esi
mov dword ptr ds:[_ZN8CCarCtrl13NumRandomCarsE], ecx
call near ptr _ZN8CCarCtrl14UpdateCarCountEP8CVehicleh
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
add esp, 0Ch
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
db 0Fh,08Ch,033h,0FDh,0FFh,0FFh ; jl 0x5d2a60
pop edi
pop esi
loc_5d2d2f:
mov ecx, dword ptr [esp + 014h]
mov al, 1
mov dword ptr fs:[0], ecx
add esp, 020h
ret
jpt_5D2AA6:
dd offset loc_5d2ba5
dd offset loc_5d2bde
dd offset loc_5d2c17
dd offset loc_5d2c50
dd offset loc_5d2aad
dd offset loc_5d2ae6
dd offset def_5D2AA6
dd offset def_5D2AA6
dd offset loc_5d2b1f
dd offset loc_5d2b5b
dd offset loc_5d2c82
nop
nop
nop
nop
.text ends
end
