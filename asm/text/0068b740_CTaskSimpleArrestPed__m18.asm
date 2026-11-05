.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN4CPed11SetPedStateE9ePedState:near
public CTaskSimpleArrestPed__m18
public loc_68b76e
public loc_68b774
public loc_68b7a9
public loc_68b7ab
public loc_68b7ba
public loc_68b7c1
.text segment byte public use32 'CODE'
CTaskSimpleArrestPed__m18:
cmp dword ptr [esp + 8], 2
push esi
mov esi, ecx
jne short loc_68b774
mov eax, dword ptr [esi + 010h]
test eax, eax
je short loc_68b76e
push 0
mov dword ptr [eax + 01Ch], 0C47A0000h
mov ecx, dword ptr [esi + 010h]
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 010h], 0
loc_68b76e:
mov al, 1
pop esi
ret 0Ch
loc_68b774:
push edi
mov edi, dword ptr [esp + 014h]
test edi, edi
je short loc_68b7c1
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_68b7c1
mov al, byte ptr [edi + 040h]
test al, al
je short loc_68b7ba
mov al, byte ptr [edi + 0Ch]
test al, al
je short loc_68b7ba
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
je short loc_68b7a9
push 032h
jmp short loc_68b7ab
loc_68b7a9:
push 0
loc_68b7ab:
call near ptr _ZN4CPed11SetPedStateE9ePedState
mov esi, dword ptr [esi + 8]
and dword ptr [esi + 0474h], 0FFFFFFBFh
loc_68b7ba:
pop edi
mov al, 1
pop esi
ret 0Ch
loc_68b7c1:
pop edi
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
