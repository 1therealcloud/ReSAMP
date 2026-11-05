.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870010__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4b9c90:near
public sub_4b9c90
public loc_4b9d04
public loc_4b9d1d
public loc_4b9d24
.text segment byte public use32 'CODE'
sub_4b9c90:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b9c90
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, dword ptr [eax + 014h]
test esi, esi
push edi
mov ebx, ecx
je short loc_4b9d24
lea edi, [eax + 01Ch]
movsx eax, word ptr [eax + 0Eh]
cmp eax, 0C8h
je short loc_4b9d1d
cmp eax, 03A7h
jne short loc_4b9d24
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_4b9d04
push esi
push edi
mov ecx, eax
call near ptr CTask_870010__constructor
mov dword ptr [ebx + 024h], eax
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 0Ch
loc_4b9d04:
xor eax, eax
mov dword ptr [ebx + 024h], eax
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 0Ch
loc_4b9d1d:
mov dword ptr [ebx + 024h], 0
loc_4b9d24:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
