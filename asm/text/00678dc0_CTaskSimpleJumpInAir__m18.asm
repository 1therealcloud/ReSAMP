.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public CTaskSimpleJumpInAir__m18
public loc_678dfe
public loc_678e0a
public loc_678e35
public loc_678e4e
public loc_678e53
.text segment byte public use32 'CODE'
CTaskSimpleJumpInAir__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 1
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov esi, ecx
jne short loc_678e4e
test dword ptr [ebx + 0470h], 080000h
jne short loc_678e0a
mov edi, dword ptr [esp + 018h]
test edi, edi
je short loc_678e53
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 020h
jne short loc_678dfe
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 8]
cmp eax, 047h
je short loc_678e0a
loc_678dfe:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 05Dh
jne short loc_678e53
loc_678e0a:
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je short loc_678e35
mov dword ptr [eax + 01Ch], 0C1000000h
mov eax, dword ptr [esi + 01Ch]
or byte ptr [eax + 02Eh], 4
mov ecx, dword ptr [esi + 01Ch]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 01Ch], 0
loc_678e35:
mov eax, dword ptr [ebx + 046Ch]
pop edi
and eax, 0FFFFFDFFh
mov dword ptr [ebx + 046Ch], eax
pop esi
mov al, 1
pop ebx
ret 0Ch
loc_678e4e:
cmp eax, 2
je short loc_678e0a
loc_678e53:
pop edi
pop esi
xor al, al
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
