.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
public sub_5f77a0
public loc_5f77f6
.text segment byte public use32 'CODE'
sub_5f77a0:
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_5f77f6
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
cmp eax, 047h
jne short loc_5f77f6
mov ecx, dword ptr [edi + 4]
mov esi, dword ptr [ecx + 010h]
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 028h]
test eax, eax
je short loc_5f77f6
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 028h]
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne short loc_5f77f6
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 028h]
mov ecx, dword ptr [edi]
push eax
add ecx, 8
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
je short loc_5f77f6
pop edi
xor al, al
pop esi
ret
loc_5f77f6:
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
