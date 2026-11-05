.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e9430:near
public sub_7e11e0
public loc_7e121c
.text segment byte public use32 'CODE'
sub_7e11e0:
mov eax, dword ptr [esp + 4]
xor edx, edx
cmp eax, edx
je short loc_7e121c
mov ecx, dword ptr [eax + 01Ch]
cmp ecx, edx
je short loc_7e121c
push esi
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 8], edx
mov dword ptr [eax + 018h], edx
mov esi, dword ptr [ecx + 0Ch]
push edx
neg esi
sbb esi, esi
push eax
and esi, 7
mov dword ptr [ecx], esi
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 014h]
push ecx
call near ptr sub_7e9430
add esp, 0Ch
xor eax, eax
pop esi
ret
loc_7e121c:
mov eax, 0FFFFFFFEh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
