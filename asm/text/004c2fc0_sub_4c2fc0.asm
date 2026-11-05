.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z:near
extern ??0CTaskComplexCarDriveMissionKillPed@@QAE@PAVCVehicle@@PAVCEntity@@@Z:near
extern CTaskComplexLeaveCarAndFlee__ctor:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern CTask_86D9F0__constructor:near
extern CTask_86E518__constructor:near
extern _Z13FindPlayerPedi:near
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZN24CTaskComplexKillCriminalC2EP4CPedb:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _eh_handler_4c2fc0:near
extern sub_4bc3e0:near
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_c17900:byte
extern unk_c18cec:byte
extern unk_c18cf0:byte
public sub_4c2fc0
public loc_4c3052
public loc_4c306d
public loc_4c30aa
public loc_4c30be
public loc_4c310f
public loc_4c3128
public loc_4c318c
public loc_4c31c0
public loc_4c3225
public loc_4c3240
public loc_4c3248
public loc_4c327a
public loc_4c32b6
public loc_4c32ef
public loc_4c3343
public loc_4c3360
public loc_4c3376
public loc_4c33ad
public loc_4c33e1
public loc_4c3416
public loc_4c3418
public loc_4c341b
.text segment byte public use32 'CODE'
sub_4c2fc0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4c2fc0
push eax
mov dword ptr fs:[0], esp
push ebx
push ebp
mov ebx, ecx
mov edx, dword ptr [ebx]
mov ecx, dword ptr [edx + 058Ch]
push esi
push edi
mov edi, dword ptr [esp + 020h]
mov esi, dword ptr [edi + 018h]
xor ebp, ebp
cmp ecx, ebp
je near ptr loc_4c341b
cmp ecx, dword ptr [edi + 014h]
jne near ptr loc_4c341b
movsx eax, word ptr [edi + 0Eh]
cmp eax, 02D9h
jg near ptr loc_4c31c0
je near ptr loc_4c310f
sub eax, 0F4h
je near ptr loc_4c30be
sub eax, 01CEh
je short loc_4c306d
sub eax, 014h
jne near ptr loc_4c341b
push edx
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_4c3052
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], 1
jmp near ptr loc_4c3343
loc_4c3052:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], 2
jmp near ptr loc_4c3376
loc_4c306d:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], ebp
je near ptr loc_4c3416
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ecx + 058Ch]
mov esi, dword ptr [edx + 014h]
cmp esi, ebp
je short loc_4c30aa
push ebp
push ebp
push ebp
add esi, 030h
push esi
push edx
mov ecx, eax
call near ptr CTaskComplexLeaveCarAndFlee__ctor
jmp near ptr loc_4c3418
loc_4c30aa:
push ebp
push ebp
push ebp
lea esi, [edx + 4]
push esi
push edx
mov ecx, eax
call near ptr CTaskComplexLeaveCarAndFlee__ctor
jmp near ptr loc_4c3418
loc_4c30be:
mov edx, dword ptr [edx + 047Ch]
movsx esi, byte ptr [edx + 0D0h]
cmp esi, ebp
jl near ptr loc_4c341b
mov edx, esi
shl edx, 6
cmp dword ptr [edx + unk_c17900], ebp
je near ptr loc_4c341b
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 3
je near ptr loc_4c3416
push esi
mov ecx, eax
call near ptr CTask_86E518__constructor
jmp near ptr loc_4c3418
loc_4c310f:
cmp esi, ebp
je near ptr loc_4c341b
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
je short loc_4c3128
cmp al, 2
jne near ptr loc_4c341b
loc_4c3128:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 028h]
push -1
mov ebp, eax
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp eax, ebp
jne short loc_4c318c
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
je short loc_4c318c
mov ecx, dword ptr [ebx]
cmp byte ptr [ecx + 0484h], 1
jne short loc_4c318c
cmp dword ptr [edi + 01Ch], 031h
jne short loc_4c318c
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 4
je near ptr loc_4c3416
mov edx, dword ptr [ebx]
mov ecx, dword ptr [edx + 058Ch]
push ecx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z
jmp near ptr loc_4c3418
loc_4c318c:
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov dword ptr [esp + 018h], 5
je near ptr loc_4c3416
mov edx, dword ptr [ebx]
mov ecx, dword ptr [edx + 058Ch]
push esi
push ecx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMissionKillPed@@QAE@PAVCVehicle@@PAVCEntity@@@Z
jmp near ptr loc_4c3418
loc_4c31c0:
sub eax, 03E8h
je near ptr loc_4c32ef
sub eax, 01Fh
je near ptr loc_4c327a
sub eax, 04Ah
jne near ptr loc_4c341b
cmp esi, ebp
je near ptr loc_4c341b
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne short loc_4c3225
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_4c3240
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 0Ah
je near ptr loc_4c3416
push ebp
push esi
mov ecx, eax
call near ptr _ZN24CTaskComplexKillCriminalC2EP4CPedb
jmp near ptr loc_4c3418
loc_4c3225:
cmp al, 2
jne near ptr loc_4c341b
mov ecx, dword ptr [esi + 0460h]
cmp ecx, ebp
je short loc_4c3248
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4c3248
loc_4c3240:
mov dword ptr [ebx + 024h], ebp
jmp near ptr loc_4c341b
loc_4c3248:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 0Bh
je near ptr loc_4c3416
mov edx, dword ptr [esi + 0460h]
push ebp
push edx
mov ecx, eax
call near ptr _ZN24CTaskComplexKillCriminalC2EP4CPedb
jmp near ptr loc_4c3418
loc_4c327a:
cmp esi, ebp
je near ptr loc_4c341b
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne short loc_4c32b6
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 0Ch
je near ptr loc_4c3416
push esi
mov ecx, eax
call near ptr CTask_86D9F0__constructor
jmp near ptr loc_4c3418
loc_4c32b6:
cmp al, 2
jne near ptr loc_4c341b
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 0Dh
je near ptr loc_4c3416
mov ecx, dword ptr [esi + 0460h]
push ecx
mov ecx, eax
call near ptr CTask_86D9F0__constructor
jmp near ptr loc_4c3418
loc_4c32ef:
cmp esi, ebp
je near ptr loc_4c341b
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne near ptr loc_4c33ad
push edi
push esi
push edx
call near ptr sub_4bc3e0
add esp, 0Ch
test al, al
jne near ptr loc_4c33ad
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + 058Ch]
cmp ecx, ebp
je short loc_4c3360
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_4c3360
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], 6
loc_4c3343:
cmp eax, ebp
je near ptr loc_4c3416
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ecx + 058Ch]
push edx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z
jmp near ptr loc_4c3418
loc_4c3360:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 018h], 7
loc_4c3376:
cmp eax, ebp
je near ptr loc_4c3416
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
mov ecx, dword ptr [ebx]
push edx
mov edx, dword ptr [ecx + 058Ch]
push ebp
push edx
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp short loc_4c3418
loc_4c33ad:
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
jne short loc_4c33e1
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 8
je short loc_4c3416
push 1
push ebp
push ebp
push ebp
push -1
push esi
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_4c3418
loc_4c33e1:
cmp al, 2
jne short loc_4c341b
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 9
je short loc_4c3416
mov ecx, dword ptr [esi + 0460h]
push 1
push ebp
push ebp
push ebp
push -1
push ecx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_4c3418
loc_4c3416:
xor eax, eax
loc_4c3418:
mov dword ptr [ebx + 024h], eax
loc_4c341b:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
.text ends
end
