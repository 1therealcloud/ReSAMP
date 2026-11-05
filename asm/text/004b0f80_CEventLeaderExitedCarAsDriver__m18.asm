.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
public CEventLeaderExitedCarAsDriver__m18
public loc_4b0f90
public loc_4b0fc8
public loc_4b0ff0
public loc_4b0ffe
.text segment byte public use32 'CODE'
CEventLeaderExitedCarAsDriver__m18:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
add ebx, 8
xor edi, edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4b0f90:
push edi
mov ecx, ebx
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov esi, eax
test esi, esi
je short loc_4b0ff0
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_4b0fc8
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_4b0fc8
mov ecx, ebx
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov ecx, dword ptr [esi + 058Ch]
cmp ecx, dword ptr [eax + 058Ch]
je short loc_4b0ffe
loc_4b0fc8:
mov ecx, dword ptr [esi + 047Ch]
push 02BCh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne short loc_4b0ffe
mov ecx, dword ptr [esi + 047Ch]
push 02CEh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne short loc_4b0ffe
loc_4b0ff0:
inc edi
cmp edi, 7
jl short loc_4b0f90
pop edi
pop esi
xor al, al
pop ebx
ret 4
loc_4b0ffe:
pop edi
pop esi
mov al, 1
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
