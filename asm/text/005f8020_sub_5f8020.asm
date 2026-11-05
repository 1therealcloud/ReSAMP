.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership21GetObjectForPedToHoldEv:near
extern _ZN4CPed21GiveObjectToPedToHoldEih:near
extern sub_5f6ae0:near
public sub_5f8020
public loc_5f8055
public loc_5f8060
public loc_5f8074
public loc_5f8087
public loc_5f80ca
.text segment byte public use32 'CODE'
sub_5f8020:
push esi
mov esi, dword ptr [esp + 8]
mov edx, dword ptr [esi + 0474h]
and edx, 0FDFFFFFFh
push edi
mov edi, ecx
mov dword ptr [esi + 0474h], edx
mov eax, dword ptr [edi + 020h]
test eax, eax
je short loc_5f8055
mov ecx, dword ptr [eax + 0480h]
test ecx, ecx
je short loc_5f8055
and dword ptr [esi + 0470h], 0FFEFFFFFh
loc_5f8055:
lea ecx, [edi + 4]
xor eax, eax
mov edx, ecx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5f8060:
cmp dword ptr [edx], esi
je short loc_5f80ca
inc eax
add edx, 4
cmp eax, 7
jl short loc_5f8060
cmp dword ptr [edi + 020h], esi
je short loc_5f80ca
xor eax, eax
loc_5f8074:
cmp dword ptr [ecx], 0
je short loc_5f8087
inc eax
add ecx, 4
cmp eax, 7
jl short loc_5f8074
pop edi
pop esi
ret 4
loc_5f8087:
cmp eax, -1
je short loc_5f80ca
push eax
push esi
mov ecx, edi
call near ptr sub_5f6ae0
mov eax, dword ptr [edi]
mov cl, byte ptr [eax + 02D0h]
test cl, cl
jne short loc_5f80ca
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + esi*1 + 05A0h]
test eax, eax
jne short loc_5f80ca
call near ptr _ZN19CPedGroupMembership21GetObjectForPedToHoldEv
cmp eax, -1
je short loc_5f80ca
push 1
push eax
mov ecx, esi
call near ptr _ZN4CPed21GiveObjectToPedToHoldEih
loc_5f80ca:
pop edi
pop esi
ret 4
db 090h
.text ends
end
