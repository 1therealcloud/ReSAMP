.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager16GetAnimBlockNameE12AssocGroupId:near
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN22CTaskSimpleGangDriveBy15ANIM_LOOP_STARTE:byte
extern _ZN22CTaskSimpleGangDriveBy23FinishAnimGangDriveByCBEP21CAnimBlendAssociationPv:near
extern _ZNK4CPed8IsPlayerEv:near
extern fZero:byte
extern random:near
extern unk_858c20:byte
public _ZN22CTaskSimpleGangDriveBy10ManageAnimEP4CPed
public loc_627b45
public loc_627b69
public loc_627b6f
public loc_627b83
public loc_627b94
public loc_627ba8
public loc_627bb0
public loc_627bcf
public loc_627bd9
public loc_627bf6
public loc_627c44
public loc_627c79
public loc_627c83
public loc_627c85
.text segment byte public use32 'CODE'
_ZN22CTaskSimpleGangDriveBy10ManageAnimEP4CPed:
mov edx, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 028h]
lea eax, [ecx + ecx*4]
mov eax, dword ptr [edx + eax*4]
test eax, eax
jne short loc_627b45
push ecx
call near ptr _ZN12CAnimManager16GetAnimBlockNameE12AssocGroupId
push eax
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
add esp, 8
loc_627b45:
mov dl, byte ptr [eax + 010h]
mov ecx, eax
sub ecx, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar ecx, 5
cmp dl, 1
je short loc_627b6f
add ecx, 063E7h
push 8
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_627b69:
xor al, al
pop esi
ret 4
loc_627b6f:
mov al, byte ptr [esi + 9]
test al, al
jne short loc_627b83
push ecx
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 9], 1
loc_627b83:
mov eax, dword ptr [esi + 024h]
cmp eax, 0BFh
jne short loc_627b94
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_627b69
loc_627b94:
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
jne short loc_627bb0
cmp word ptr [esi + 016h], cx
jg short loc_627ba8
mov dl, byte ptr [esi + 0Ch]
test dl, dl
jne short loc_627bd9
loc_627ba8:
test ecx, ecx
je near ptr loc_627c85
loc_627bb0:
movsx edx, word ptr [ecx + 02Ch]
cmp edx, eax
je near ptr loc_627c85
mov al, byte ptr [esi + 0Fh]
cmp al, 1
je short loc_627bcf
cmp al, 2
je short loc_627bcf
cmp al, 3
jne near ptr loc_627c85
loc_627bcf:
cmp byte ptr [esi + 010h], 4
jge near ptr loc_627c85
loc_627bd9:
push ebx
xor bl, bl
test ecx, ecx
push edi
je short loc_627bf6
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov eax, dword ptr [esi + 02Ch]
and byte ptr [eax + 02Eh], 0FEh
mov bl, 1
loc_627bf6:
mov eax, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 028h]
mov edi, dword ptr [esp + 010h]
mov edx, dword ptr [edi + 018h]
push 040800000h
push eax
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
push esi
push offset _ZN22CTaskSimpleGangDriveBy23FinishAnimGangDriveByCBEP21CAnimBlendAssociationPv
mov ecx, eax
mov dword ptr [esi + 02Ch], eax
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
cmp byte ptr [esi + 0Fh], 3
jne short loc_627c44
cmp byte ptr [esi + 011h], 1
jg short loc_627c44
mov eax, dword ptr [esi + 030h]
movsx ecx, word ptr [eax + 020h]
push ecx
push 2
call near ptr random
add esp, 8
mov byte ptr [esi + 011h], al
loc_627c44:
test bl, bl
je short loc_627c79
mov edx, dword ptr ds:[_ZN22CTaskSimpleGangDriveBy15ANIM_LOOP_STARTE]
mov ecx, dword ptr [esi + 02Ch]
push edx
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov eax, dword ptr [esi + 02Ch]
and byte ptr [eax + 02Eh], 0FEh
mov ecx, edi
mov byte ptr [esi + 010h], 1
mov byte ptr [esi + 0Fh], 0
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_627c83
mov word ptr [esi + 016h], 064h
jmp short loc_627c83
loc_627c79:
mov al, byte ptr [esi + 0Fh]
mov byte ptr [esi + 010h], al
mov byte ptr [esi + 0Fh], 0
loc_627c83:
pop edi
pop ebx
loc_627c85:
mov esi, dword ptr [esi + 02Ch]
test esi, esi
je near ptr loc_627b69
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 041h
jne near ptr loc_627b69
fld dword ptr [esi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_627b69
mov al, 1
pop esi
ret 4
db 090h,090h
.text ends
end
