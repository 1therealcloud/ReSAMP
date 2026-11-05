.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern _ZNK4CPed8IsPlayerEv:near
public CEventPlayerCommand__m18
public loc_4b24f4
public loc_4b2508
public loc_4b2516
.text segment byte public use32 'CODE'
CEventPlayerCommand__m18:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
add edi, 8
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov ebx, eax
test ebx, ebx
je short loc_4b2516
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b2516
xor esi, esi
loc_4b24f4:
push esi
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
test eax, eax
je short loc_4b2508
mov al, byte ptr [eax + 02Fh]
cmp al, byte ptr [ebx + 02Fh]
jne short loc_4b2516
loc_4b2508:
inc esi
cmp esi, 7
jl short loc_4b24f4
pop edi
pop esi
mov al, 1
pop ebx
ret 4
loc_4b2516:
pop edi
pop esi
xor al, al
pop ebx
ret 4
db 090h,090h
.text ends
end
