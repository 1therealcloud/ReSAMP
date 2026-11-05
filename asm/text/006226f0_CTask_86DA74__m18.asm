.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
public CTask_86DA74__m18
public loc_622720
public loc_62272a
public loc_622783
.text segment byte public use32 'CODE'
CTask_86DA74__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 2
push esi
mov esi, ecx
jne short loc_62272a
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_622720
push 0
mov dword ptr [eax + 01Ch], 0C47A0000h
mov ecx, dword ptr [esi + 018h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov dword ptr [esi + 018h], 0
loc_622720:
mov byte ptr [esi + 014h], 1
mov al, 1
pop esi
ret 0Ch
loc_62272a:
cmp eax, 1
push edi
jne short loc_622783
mov al, byte ptr [esi + 8]
test al, al
jne short loc_622783
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_622783
cmp word ptr [eax + 02Ch], 015Eh
jne short loc_622783
mov edi, dword ptr [esp + 014h]
test edi, edi
je short loc_622783
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_622783
mov ecx, dword ptr [edi + 014h]
cmp ecx, dword ptr [esi + 0Ch]
jne short loc_622783
mov ecx, dword ptr [esi + 018h]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
mov byte ptr [esi + 014h], 1
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
pop edi
mov dword ptr [esi + 018h], 0
mov al, 1
pop esi
ret 0Ch
loc_622783:
pop edi
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
