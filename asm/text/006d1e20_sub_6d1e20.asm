.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
public sub_6d1e20
public loc_6d1e53
public loc_6d1e59
.text segment byte public use32 'CODE'
sub_6d1e20:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 04F8h]
cmp eax, 2
je short loc_6d1e59
cmp eax, 5
je short loc_6d1e59
cmp eax, 4
je short loc_6d1e59
cmp eax, 7
je short loc_6d1e59
mov ecx, dword ptr [esp + 8]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6d1e53
cmp dword ptr [esi + 04F8h], 3
je short loc_6d1e59
loc_6d1e53:
mov al, 1
pop esi
ret 4
loc_6d1e59:
xor al, al
pop esi
ret 4
db 090h
.text ends
end
