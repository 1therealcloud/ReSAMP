.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z:near
extern CTaskComplexSmartFleeEntity__ctor:near
extern _ZN15CTaskSimpleDuckC2Ehts:near
extern _ZN24CTaskComplexKillCriminalC2EP4CPedb:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN32CTaskComplexKillPedOnFootStealthC2EP4CPed:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _eh_handler_4bc710:near
extern sub_4bc3e0:near
extern unk_86f674:byte
extern unk_86f678:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
extern unk_c18cec:byte
extern unk_c18cf0:byte
public sub_4bc710
public loc_4bc7b9
public loc_4bc7eb
public loc_4bc83f
public loc_4bc88f
public loc_4bc8d8
public loc_4bc8f6
public loc_4bc95a
public loc_4bc9b2
public loc_4bc9ce
public loc_4bca16
public loc_4bca44
public loc_4bca4c
public loc_4bca89
public loc_4bcad4
public loc_4bcae2
public loc_4bcb14
public loc_4bcb38
public loc_4bcb3a
public def_4BC8EF
public jpt_4BC8EF
public loc_4bcb68
.text segment byte public use32 'CODE'
sub_4bc710:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bc710
push eax
mov dword ptr fs:[0], esp
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
push esi
mov esi, dword ptr [ebx + 014h]
xor ebp, ebp
cmp esi, ebp
push edi
mov edi, ecx
db 0Fh,084h,01h,04h,00h,00h ; je 0x4bcb3d
movsx eax, word ptr [ebx + 0Eh]
cmp eax, 038Fh
jg near ptr loc_4bc8d8
je near ptr loc_4bc88f
cmp eax, 01ABh
jg near ptr loc_4bc7eb
je short loc_4bc7b9
cmp eax, 0C8h
db 0Fh,084h,0DBh,02h,00h,00h ; je 0x4bca44
cmp eax, 019Fh
db 0Fh,085h,0C9h,03h,00h,00h ; jne 0x4bcb3d
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
db 0Fh,085h,0B2h,03h,00h,00h ; jne 0x4bcb3d
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], ebp
db 0Fh,084h,093h,03h,00h,00h ; je 0x4bcb38
push -1
push 0BB8h
push ebp
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
db 0E9h,081h,03h,00h,00h ; jmp 0x4bcb3a
loc_4bc7b9:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 0Bh
db 0Fh,084h,061h,03h,00h,00h ; je 0x4bcb38
push -1
push 0967Fh
push ebp
mov ecx, eax
call near ptr _ZN15CTaskSimpleDuckC2Ehts
db 0E9h,04Fh,03h,00h,00h ; jmp 0x4bcb3a
loc_4bc7eb:
cmp eax, 02D6h
db 0Fh,085h,047h,03h,00h,00h ; jne 0x4bcb3d
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 058Ch]
cmp ecx, ebp
je short loc_4bc83f
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_4bc83f
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 7
db 0Fh,084h,0Eh,03h,00h,00h ; je 0x4bcb38
mov ecx, dword ptr [edi]
mov edx, dword ptr [ecx + 058Ch]
push edx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z
db 0E9h,0FBh,02h,00h,00h ; jmp 0x4bcb3a
loc_4bc83f:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 8
db 0Fh,084h,0DBh,02h,00h,00h ; je 0x4bcb38
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
mov ecx, dword ptr [edi]
push edx
mov edx, dword ptr [ecx + 058Ch]
push ebp
push edx
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
db 0E9h,0ABh,02h,00h,00h ; jmp 0x4bcb3a
loc_4bc88f:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 1
db 0Fh,084h,08Bh,02h,00h,00h ; je 0x4bcb38
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
push edx
push 1
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
db 0E9h,062h,02h,00h,00h ; jmp 0x4bcb3a
loc_4bc8d8:
sub eax, 0398h
cmp eax, 0B9h
db 0Fh,087h,055h,02h,00h,00h ; ja 0x4bcb3d
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4bcb68]
dd offset loc_4bcb68
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4bcb54]
dd offset jpt_4BC8EF
loc_4bc8f6:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 3
jne near ptr def_4BC8EF
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi + 0598h]
cmp ecx, dword ptr [eax + 0598h]
je near ptr def_4BC8EF
push ebx
push esi
push eax
call near ptr sub_4bc3e0
add esp, 0Ch
test al, al
je short loc_4bc95a
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 2
je near ptr loc_4bcb38
push 1
push ebp
push ebp
push ebp
push -1
push esi
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp near ptr loc_4bcb3a
loc_4bc95a:
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax + 046Ch]
mov ebx, 0100h
db 085h,0CBh ; test ebx, ecx
je short loc_4bc9b2
mov ecx, dword ptr [eax + 058Ch]
cmp ecx, ebp
je short loc_4bc9b2
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_4bc9b2
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 3
je near ptr loc_4bcb38
mov edx, dword ptr [edi]
mov ecx, dword ptr [edx + 058Ch]
push ecx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMissionFleeScene@@QAE@PAVCVehicle@@@Z
jmp near ptr loc_4bcb3a
loc_4bc9b2:
mov eax, dword ptr [edi]
test dword ptr [eax + 046Ch], ebx
je short loc_4bc9ce
mov eax, dword ptr [eax + 058Ch]
cmp eax, ebp
je short loc_4bc9ce
cmp dword ptr [eax + 0460h], ebp
jne short loc_4bca44
loc_4bc9ce:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 4
je near ptr loc_4bcb38
mov edx, dword ptr ds:[unk_c18cf0]
mov ecx, dword ptr ds:[unk_86f678]
push edx
mov edx, dword ptr ds:[unk_86f674]
push ecx
mov ecx, dword ptr ds:[unk_c18cec]
push edx
push ecx
push ebp
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp near ptr loc_4bcb3a
loc_4bca16:
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 3
jne near ptr def_4BC8EF
mov ecx, dword ptr [edi]
mov eax, dword ptr [esi + 0598h]
cmp eax, dword ptr [ecx + 0598h]
je near ptr def_4BC8EF
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4bca4c
loc_4bca44:
mov dword ptr [edi + 024h], ebp
jmp near ptr def_4BC8EF
loc_4bca4c:
mov edx, dword ptr [edi]
push ebx
push esi
push edx
call near ptr sub_4bc3e0
add esp, 0Ch
test al, al
je short loc_4bca89
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 5
je near ptr loc_4bcb38
push ebp
push esi
mov ecx, eax
call near ptr _ZN24CTaskComplexKillCriminalC2EP4CPedb
jmp near ptr loc_4bcb3a
loc_4bca89:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 6
je short loc_4bcad4
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
mov ecx, dword ptr ds:[unk_86f674]
push edx
mov edx, dword ptr ds:[unk_c18cec]
push ecx
push edx
push ebp
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
mov dword ptr [edi + 024h], eax
mov dword ptr [eax + 030h], 4
jmp short def_4BC8EF
loc_4bcad4:
xor eax, eax
mov dword ptr [edi + 024h], eax
mov dword ptr [eax + 030h], 4
jmp short def_4BC8EF
loc_4bcae2:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 9
je short loc_4bcb38
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
push edx
push esi
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
jmp short loc_4bcb3a
loc_4bcb14:
push 048h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, ebp
mov dword ptr [esp + 018h], 0Ah
je short loc_4bcb38
push esi
mov ecx, eax
call near ptr _ZN32CTaskComplexKillPedOnFootStealthC2EP4CPed
jmp short loc_4bcb3a
loc_4bcb38:
xor eax, eax
loc_4bcb3a:
mov dword ptr [edi + 024h], eax
def_4BC8EF:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
mov edi, edi
jpt_4BC8EF:
dd offset loc_4bcae2
dd offset loc_4bc8f6
dd offset loc_4bcb14
dd offset loc_4bca16
dd offset def_4BC8EF
loc_4bcb68:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 01h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,02h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,03h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
