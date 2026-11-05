.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexDiveFromAttachedEntityAndGetUp@@QAE@H@Z:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4baa30:near
public sub_4baa30
public loc_4baa96
public loc_4baaad
public loc_4baab4
.text segment byte public use32 'CODE'
sub_4baa30:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4baa30
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
movsx eax, word ptr [eax + 0Eh]
cmp eax, 0C8h
push esi
mov esi, ecx
je short loc_4baaad
cmp eax, 0201h
jne short loc_4baab4
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_4baa96
push 0
mov ecx, eax
call near ptr ??0CTaskComplexDiveFromAttachedEntityAndGetUp@@QAE@H@Z
mov dword ptr [esi + 024h], eax
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
loc_4baa96:
xor eax, eax
mov dword ptr [esi + 024h], eax
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
loc_4baaad:
mov dword ptr [esi + 024h], 0
loc_4baab4:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
