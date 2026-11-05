.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership12RemoveMemberEi:near
extern sub_5f6ae0:near
public _sub_5FB240
public loc_5fb250
public loc_5fb260
public loc_5fb27d
.text segment byte public use32 'CODE'
_sub_5FB240:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 020h]
test eax, eax
jne short loc_5fb27d
xor eax, eax
lea ecx, [esi + 4]
nop
loc_5fb250:
cmp dword ptr [ecx], 0
jne short loc_5fb260
inc eax
add ecx, 4
cmp eax, 7
jl short loc_5fb250
pop esi
ret
loc_5fb260:
cmp eax, -1
je short loc_5fb27d
push edi
mov edi, dword ptr [esi + eax*4 + 4]
push eax
mov ecx, esi
call near ptr _ZN19CPedGroupMembership12RemoveMemberEi
push 7
push edi
mov ecx, esi
call near ptr sub_5f6ae0
pop edi
loc_5fb27d:
pop esi
ret
db 090h
.text ends
end
