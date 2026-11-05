.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobileC2Eihh:near
extern _ZN13CMonsterTruckC2Eih:near
extern _ZN4CBmxC2Eih:near
extern _ZN5CBikeC2Eih:near
extern _ZN5CBoatC2Eih:near
extern _ZN5CHeliC2Eih:near
extern _ZN6CPlaneC2Eih:near
extern _ZN6CTrainC2Eih:near
extern _ZN8CTrailerC2Eih:near
extern _ZN8CVehiclenwEj:near
extern _ZN9CQuadBikeC2Eih:near
extern _eh_handler_421440:near
public _ZN8CCarCtrl32GetNewVehicleDependingOnCarModelEih
public loc_421475
public loc_4214b3
public loc_4214f1
public loc_421532
public loc_421573
public loc_42158c
public loc_4215ca
public loc_421608
public loc_421646
public loc_421684
public def_42146E
public loc_4216fa
public jpt_42146E
.text segment byte public use32 'CODE'
_ZN8CCarCtrl32GetNewVehicleDependingOnCarModelEih:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_421440
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 03Ch]
dec eax
cmp eax, 0Ah
db 0Fh,087h,050h,02h,00h,00h ; ja 0x4216be
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x42170c]
dd offset jpt_42146E
loc_421475:
push 07E8h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je near ptr loc_4216fa
mov ecx, dword ptr [esp + 018h]
push ecx
push esi
mov ecx, eax
call near ptr _ZN5CBoatC2Eih
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
loc_4214b3:
push 06ACh
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je near ptr loc_4216fa
mov edx, dword ptr [esp + 018h]
push edx
push esi
mov ecx, eax
call near ptr _ZN6CTrainC2Eih
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
loc_4214f1:
push 0814h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_421573
mov ecx, dword ptr [esp + 018h]
push ecx
push esi
mov ecx, eax
call near ptr _ZN5CBikeC2Eih
or byte ptr [eax + 0614h], 010h
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
loc_421532:
push 0838h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 3
je short loc_421573
mov edx, dword ptr [esp + 018h]
push edx
push esi
mov ecx, eax
call near ptr _ZN4CBmxC2Eih
or byte ptr [eax + 0614h], 010h
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
loc_421573:
xor eax, eax
or byte ptr [eax + 0614h], 010h
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
loc_42158c:
push 099Ch
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 4
je near ptr loc_4216fa
mov ecx, dword ptr [esp + 018h]
push ecx
push esi
mov ecx, eax
call near ptr _ZN13CMonsterTruckC2Eih
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
loc_4215ca:
push 09BCh
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 5
je near ptr loc_4216fa
mov edx, dword ptr [esp + 018h]
push edx
push esi
mov ecx, eax
call near ptr _ZN9CQuadBikeC2Eih
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
loc_421608:
push 0A18h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 6
je near ptr loc_4216fa
mov ecx, dword ptr [esp + 018h]
push ecx
push esi
mov ecx, eax
call near ptr _ZN5CHeliC2Eih
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
loc_421646:
push 0A04h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 7
je near ptr loc_4216fa
mov edx, dword ptr [esp + 018h]
push edx
push esi
mov ecx, eax
call near ptr _ZN6CPlaneC2Eih
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
loc_421684:
push 09F4h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 8
je short loc_4216fa
mov ecx, dword ptr [esp + 018h]
push ecx
push esi
mov ecx, eax
call near ptr _ZN8CTrailerC2Eih
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
def_42146E:
push 0988h
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 9
je short loc_4216fa
mov edx, dword ptr [esp + 018h]
push 1
push edx
push esi
mov ecx, eax
call near ptr _ZN11CAutomobileC2Eihh
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
loc_4216fa:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret
jpt_42146E:
dd offset loc_42158c
dd offset loc_4215ca
dd offset loc_421608
dd offset loc_421646
dd offset loc_421475
dd offset loc_4214b3
dd offset def_42146E
dd offset def_42146E
dd offset loc_4214f1
dd offset loc_421532
dd offset loc_421684
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
