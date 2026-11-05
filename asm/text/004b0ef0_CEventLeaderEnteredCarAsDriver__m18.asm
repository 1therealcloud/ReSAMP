.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
public CEventLeaderEnteredCarAsDriver__m18
public loc_4b0f05
public loc_4b0f0b
public loc_4b0f12
public loc_4b0f4b
public loc_4b0f59
.text segment byte public use32 'CODE'
CEventLeaderEnteredCarAsDriver__m18:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_4b0f05
mov eax, dword ptr [esp + 8]
mov cl, byte ptr [eax + 4]
test cl, cl
jne short loc_4b0f0b
loc_4b0f05:
xor al, al
pop ebx
ret 4
loc_4b0f0b:
push esi
push edi
lea edi, [eax + 8]
xor esi, esi
loc_4b0f12:
push esi
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
test eax, eax
je short loc_4b0f4b
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_4b0f59
mov ecx, dword ptr [eax + 058Ch]
cmp ecx, dword ptr [ebx + 014h]
jne short loc_4b0f59
mov eax, dword ptr [eax + 047Ch]
push 02C0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_4b0f59
loc_4b0f4b:
inc esi
cmp esi, 7
jl short loc_4b0f12
pop edi
pop esi
xor al, al
pop ebx
ret 4
loc_4b0f59:
pop edi
pop esi
mov al, 1
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
