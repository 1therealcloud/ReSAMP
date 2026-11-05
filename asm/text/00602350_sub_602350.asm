.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
public sub_602350
public loc_602395
public loc_602399
.text segment byte public use32 'CODE'
sub_602350:
push esi
add ecx, 4
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov esi, eax
test esi, esi
je short loc_602399
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0320h
je short loc_602395
mov esi, dword ptr [esi + 4]
test esi, esi
je short loc_602399
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 0320h
je short loc_602395
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_602399
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0320h
jne short loc_602399
loc_602395:
mov al, 1
pop esi
ret
loc_602399:
xor al, al
pop esi
ret
db 090h,090h,090h
.text ends
end
