.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
extern sub_601bc0:near
extern sub_601c30:near
public sub_4abac0
public loc_4abafe
public loc_4abb13
public loc_4abb27
public loc_4abb2c
.text segment byte public use32 'CODE'
sub_4abac0:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx]
push ebx
push esi
xor ebx, ebx
call dword ptr [eax + 028h]
mov esi, eax
test esi, esi
je short loc_4abb27
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 3
jne short loc_4abb27
mov edx, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [edx + 047Ch]
push esi
mov ecx, edi
call near ptr sub_601c30
test al, al
je short loc_4abafe
pop edi
pop esi
mov eax, 3
pop ebx
ret
loc_4abafe:
push esi
mov ecx, edi
call near ptr sub_601bc0
test al, al
je short loc_4abb13
pop edi
pop esi
mov eax, 2
pop ebx
ret
loc_4abb13:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4abb2c
pop edi
pop esi
mov eax, 1
pop ebx
ret
loc_4abb27:
pop esi
xor eax, eax
pop ebx
ret
loc_4abb2c:
pop edi
pop esi
mov eax, ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
