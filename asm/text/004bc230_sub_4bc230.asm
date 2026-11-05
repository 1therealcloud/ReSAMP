.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern _ZN5CTasknwEj:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _eh_handler_4bc230:near
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_c18cf0:byte
public sub_4bc230
public loc_4bc2b5
public loc_4bc2fe
public loc_4bc318
public loc_4bc358
public loc_4bc35a
public loc_4bc35d
.text segment byte public use32 'CODE'
sub_4bc230:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bc230
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
mov esi, dword ptr [eax + 014h]
test esi, esi
push edi
mov edi, ecx
je near ptr loc_4bc35d
movsx eax, word ptr [eax + 0Eh]
cmp eax, 02D6h
je short loc_4bc2b5
cmp eax, 038Fh
jne near ptr loc_4bc35d
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_4bc358
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
push ecx
push 047C35000h
push 1
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp near ptr loc_4bc35a
loc_4bc2b5:
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_4bc318
mov ecx, dword ptr [eax + 058Ch]
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_4bc2fe
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_4bc358
mov edx, dword ptr [edi]
mov ecx, dword ptr [edx + 058Ch]
push ecx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z
jmp short loc_4bc35a
loc_4bc2fe:
mov dword ptr [edi + 024h], 0
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 0Ch
loc_4bc318:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je short loc_4bc358
mov edx, dword ptr ds:[unk_c18cf0]
mov ecx, dword ptr ds:[unk_86f678]
push edx
mov edx, dword ptr ds:[unk_86f674]
push ecx
push edx
push 047C35000h
push 1
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp short loc_4bc35a
loc_4bc358:
xor eax, eax
loc_4bc35a:
mov dword ptr [edi + 024h], eax
loc_4bc35d:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
.text ends
end
