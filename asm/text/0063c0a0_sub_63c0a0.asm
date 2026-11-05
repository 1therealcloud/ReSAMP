.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleePoint__ctor:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_63c0a0:near
extern unk_86f66c:byte
extern unk_86fc78:byte
extern unk_c18ce8:byte
public sub_63c0a0
public loc_63c12c
public loc_63c177
public loc_63c1ab
public loc_63c1ae
public loc_63c1d8
public loc_63c21d
public loc_63c225
public loc_63c227
.text segment byte public use32 'CODE'
sub_63c0a0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_63c0a0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
xor eax, eax
cmp ecx, 038Eh
jg near ptr loc_63c21d
je near ptr loc_63c177
cmp ecx, 02C0h
je short loc_63c12c
cmp ecx, 0384h
jne near ptr loc_63c227
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 3
je near ptr loc_63c225
mov ecx, dword ptr ds:[unk_86fc78]
push 0
push 0
push ecx
add esi, 014h
push esi
push 6
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_63c12c:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je near ptr loc_63c225
mov ecx, dword ptr [esi + 020h]
xor edx, edx
mov dl, byte ptr [esi + 024h]
push 1
push edx
mov edx, dword ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_63c177:
mov al, byte ptr [esi + 024h]
test al, al
push 044h
je short loc_63c1d8
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 1
je near ptr loc_63c225
mov esi, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 014h]
test edx, edx
je short loc_63c1ab
add edx, 030h
jmp short loc_63c1ae
loc_63c1ab:
lea edx, [esi + 4]
loc_63c1ae:
mov ecx, dword ptr ds:[unk_86f66c]
push ecx
mov ecx, dword ptr ds:[unk_c18ce8]
push ecx
push 0
push edx
mov ecx, eax
call near ptr CTaskComplexSmartFleePoint__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_63c1d8:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 2
je short loc_63c225
mov edx, dword ptr ds:[unk_86f66c]
mov ecx, dword ptr ds:[unk_c18ce8]
push edx
push ecx
push 0
add esi, 014h
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleePoint__ctor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_63c21d:
cmp ecx, 0516h
jne short loc_63c227
loc_63c225:
xor eax, eax
loc_63c227:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
