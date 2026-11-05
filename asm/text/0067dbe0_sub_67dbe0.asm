.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern dummy_67A380:near
public sub_67dbe0
public loc_67dc00
public loc_67dc32
public loc_67dc52
public loc_67dc85
public loc_67dc97
public loc_67dcbd
public loc_67dccf
public loc_67dce3
public loc_67dcf5
public loc_67dd10
public loc_67dd21
public loc_67dd58
public loc_67dd6a
public loc_67dd81
public loc_67dd86
public loc_67dd8b
public loc_67dd94
public loc_67dd9a
public loc_67dd9d
public loc_67ddd6
public loc_67dde6
public loc_67ddec
.text segment byte public use32 'CODE'
sub_67dbe0:
push ebx
push esi
mov esi, ecx
movsx eax, byte ptr [esi + 0Dh]
dec eax
xor ebx, ebx
cmp eax, 5
push edi
mov edi, dword ptr [esp + 010h]
db 0Fh,087h,0A4h,01h,00h,00h ; ja 0x67dd9d
db 0FFh,024h,085h,0ECh,0DDh,067h,00h ; jmp dword ptr [eax*4 + 0x67ddec]
loc_67dc00:
mov ecx, dword ptr [esi + 02Ch]
cmp ecx, ebx
je short loc_67dc32
push ebx
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov eax, dword ptr [edi + 018h]
push 040800000h
push 081h
push ebx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov byte ptr [esi + 0Eh], 1
mov byte ptr [esi + 0Ah], bl
jmp near ptr loc_67dd94
loc_67dc32:
mov ecx, dword ptr [edi + 018h]
push 041000000h
push 080h
push ebx
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov byte ptr [esi + 0Eh], 1
mov byte ptr [esi + 0Ah], bl
jmp near ptr loc_67dd94
loc_67dc52:
cmp byte ptr [esi + 0Eh], bl
jne short loc_67dc85
push 040800000h
mov al, 3
push 083h
mov byte ptr [esi + 0Dh], al
mov byte ptr [esi + 0Eh], al
mov edx, dword ptr [edi + 018h]
push ebx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [esi + 02Ch], eax
and byte ptr [eax + 02Eh], 0FEh
mov byte ptr [esi + 0Ah], bl
jmp near ptr loc_67dd9a
loc_67dc85:
mov ecx, dword ptr [esi + 02Ch]
cmp ecx, ebx
je short loc_67dc97
push ebx
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_67dc97:
mov eax, dword ptr [edi + 018h]
push 0447A0000h
push 082h
push ebx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 0Eh], 2
mov byte ptr [esi + 0Ah], bl
jmp near ptr loc_67dd9a
loc_67dcbd:
mov ecx, dword ptr [esi + 02Ch]
cmp ecx, ebx
je short loc_67dccf
push ebx
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_67dccf:
mov ecx, dword ptr [edi + 018h]
push 0447A0000h
push 083h
push ebx
push ecx
jmp near ptr loc_67dd8b
loc_67dce3:
mov ecx, dword ptr [esi + 02Ch]
cmp ecx, ebx
je short loc_67dcf5
push ebx
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_67dcf5:
mov eax, dword ptr [esi + 02Ch]
cmp eax, ebx
je short loc_67dd10
cmp word ptr [eax + 02Ch], 083h
jne short loc_67dd10
push 041800000h
push 085h
jmp short loc_67dd86
loc_67dd10:
mov eax, dword ptr [edi + 018h]
push 0447A0000h
push 085h
push ebx
push eax
jmp short loc_67dd8b
loc_67dd21:
mov ecx, dword ptr [edi + 04D4h]
mov edx, dword ptr [edi + 018h]
push 0447A0000h
push 3
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push 1
mov ecx, edi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 05Ch]
mov eax, dword ptr [edi + 0480h]
cmp eax, ebx
je short loc_67dd58
mov dword ptr [eax + 014h], ebx
loc_67dd58:
mov ecx, dword ptr [esi + 02Ch]
cmp ecx, ebx
je short loc_67dd6a
push ebx
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
loc_67dd6a:
cmp byte ptr [esi + 0Dh], 6
push 0447A0000h
jne short loc_67dd81
mov ecx, dword ptr [edi + 018h]
push 086h
push ebx
push ecx
jmp short loc_67dd8b
loc_67dd81:
push 084h
loc_67dd86:
mov edx, dword ptr [edi + 018h]
push ebx
push edx
loc_67dd8b:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov byte ptr [esi + 0Ah], 1
loc_67dd94:
add esp, 010h
mov dword ptr [esi + 02Ch], eax
loc_67dd9a:
mov byte ptr [esi + 9], bl
loc_67dd9d:
mov ecx, dword ptr [esi + 02Ch]
cmp ecx, ebx
je short loc_67dde6
push esi
push offset dummy_67A380
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
cmp dword ptr [edi + 0480h], ebx
je short loc_67dde6
mov eax, dword ptr [esi + 02Ch]
test byte ptr [eax + 02Eh], 1
je short loc_67dde6
mov ax, word ptr [eax + 02Ch]
cmp ax, 082h
je short loc_67ddd6
cmp ax, 083h
je short loc_67ddd6
cmp ax, 085h
jne short loc_67dde6
loc_67ddd6:
push 1
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
mov eax, dword ptr [esi + 02Ch]
fstp dword ptr [eax + 024h]
add esp, 4
loc_67dde6:
pop edi
pop esi
pop ebx
ret 4
loc_67ddec:
dd offset loc_67dc00
db 052h,0DCh,067h,00h,0BDh,0DCh,067h,00h,021h,0DDh,067h,00h,0E3h,0DCh,067h,00h
db 021h,0DDh,067h,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
