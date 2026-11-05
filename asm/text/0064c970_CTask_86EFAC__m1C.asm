.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85B2E0__destructor:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN21CTaskSimpleBikeJacked19FinishAnimBikeHitCBEP21CAnimBlendAssociationPv:near
extern _ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _Znwj:near
extern _eh_handler_64c970:near
extern _rand:near
extern sub_4afcf0:near
extern sub_4f5ba0:near
extern sub_5dfd90:near
extern sub_6497a0:near
extern sub_6497f0:near
extern unk_858c24:byte
public CTask_86EFAC__m1C
public loc_64c9a6
public loc_64c9bd
public loc_64c9d2
public loc_64ca70
public loc_64ca8f
public loc_64caaf
public loc_64cb04
public loc_64cb23
public loc_64cb60
public loc_64cb7f
public loc_64cbcf
public loc_64cc1e
public loc_64cc20
public loc_64cc23
.text segment byte public use32 'CODE'
CTask_86EFAC__m1C:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_64c970
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_64c9a6
mov al, 1
pop esi
mov ecx, dword ptr [esp + 048h]
mov dword ptr fs:[0], ecx
add esp, 054h
ret 4
loc_64c9a6:
push edi
mov edi, dword ptr [esp + 060h]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne short loc_64c9d2
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_64c9d2
loc_64c9bd:
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 048h]
mov dword ptr fs:[0], ecx
add esp, 054h
ret 4
loc_64c9d2:
mov al, byte ptr [esi + 8]
test al, al
je near ptr loc_64ca70
mov eax, dword ptr [esi + 010h]
cmp eax, 0BFh
je short loc_64c9bd
push 042C80000h
push eax
mov eax, dword ptr [edi + 018h]
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr [esi + 014h]
add esp, 010h
xor ecx, ecx
mov cl, byte ptr [esi + 024h]
push 1
push ecx
mov ecx, dword ptr [esi + 01Ch]
push edx
push ecx
push 0
push 037h
push 0
push 0
lea edx, [eax + 0E0h]
push edx
lea ecx, [eax + 044h]
push ecx
push eax
lea ecx, [esp + 040h]
call near ptr sub_4afcf0
mov dl, byte ptr [esp + 049h]
mov edi, dword ptr [edi + 047Ch]
or dl, 2
mov byte ptr [esp + 049h], dl
push 1
lea edx, [esp + 018h]
push edx
lea ecx, [edi + 068h]
mov dword ptr [esp + 060h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 014h]
mov dword ptr [esi + 010h], 0BFh
mov dword ptr [esp + 058h], 0FFFFFFFFh
call near ptr _CEvent_85B2E0__destructor
jmp near ptr loc_64cc23
loc_64ca70:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_64ca8f
mov ecx, dword ptr [esi + 014h]
push edi
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_64ca8f
mov ecx, edi
call near ptr sub_5dfd90
loc_64ca8f:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_64caaf
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_64caaf
lea ecx, [eax + 0138h]
call near ptr sub_4f5ba0
loc_64caaf:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne near ptr loc_64cbcf
mov ecx, dword ptr [esi + 020h]
xor eax, eax
test ecx, ecx
je short loc_64cb04
mov eax, dword ptr [ecx + 018h]
push 016Dh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_64cb04
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [ecx + 018h]
push 016Ch
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_64cb04
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [eax + 018h]
push 016Bh
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
loc_64cb04:
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
je short loc_64cb7f
test eax, eax
je short loc_64cb23
fld dword ptr [eax + 020h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne near ptr loc_64cbcf
loc_64cb23:
test ecx, ecx
je short loc_64cb7f
call near ptr _rand
mov edx, dword ptr [esi + 014h]
push 0
and eax, 03FFh
cmp eax, 0200h
push edx
push edi
jle short loc_64cb60
call near ptr sub_6497a0
add esp, 0Ch
test al, al
jne short loc_64cb7f
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 020h]
push 0
push eax
push edi
push ecx
call near ptr sub_6497f0
add esp, 010h
jmp short loc_64cb7f
loc_64cb60:
mov eax, dword ptr [esi + 020h]
push eax
call near ptr sub_6497f0
add esp, 010h
test al, al
jne short loc_64cb7f
mov ecx, dword ptr [esi + 014h]
push 0
push ecx
push edi
call near ptr sub_6497a0
add esp, 0Ch
loc_64cb7f:
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ecx]
call dword ptr [edx + 0BCh]
mov eax, dword ptr [eax]
mov ecx, dword ptr [edi + 018h]
push 041000000h
push 0C9h
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN21CTaskSimpleBikeJacked19FinishAnimBikeHitCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
push 0
push 0
push 0
push 0
push 03F800000h
push 0
push 048h
lea ecx, [edi + 0138h]
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
loc_64cbcf:
mov eax, dword ptr [esi + 028h]
test eax, eax
jne short loc_64cc23
push 01Ch
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 060h], eax
test eax, eax
mov dword ptr [esp + 058h], 1
je short loc_64cc1e
mov edx, dword ptr [esi + 018h]
push edx
push 0
push 0
lea ecx, [esp + 014h]
push ecx
mov ecx, eax
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
call near ptr _ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii
jmp short loc_64cc20
loc_64cc1e:
xor eax, eax
loc_64cc20:
mov dword ptr [esi + 028h], eax
loc_64cc23:
mov ecx, dword ptr [esp + 050h]
pop edi
xor al, al
pop esi
mov dword ptr fs:[0], ecx
add esp, 054h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
