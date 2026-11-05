.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPad__GetLastTouched:near
extern CPad__SetTouched:near
extern _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation:near
extern _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZNK16CPedIntelligence11GetTaskHoldEb:near
extern fZero:byte
extern random:near
extern unk_8d2fec:byte
extern unk_b6f065:byte
extern unk_b7cf28:byte
extern unk_c19664:byte
public CTaskSimplePlayerOnFoot__PlayIdleAnimations
public loc_6872eb
public loc_687341
public loc_687348
public loc_6873d0
public loc_6873fe
public loc_68740d
public loc_687430
public loc_6874c0
public loc_6874f0
public loc_687501
public loc_68750e
public loc_687518
public loc_687519
.text segment byte public use32 'CODE'
CTaskSimplePlayerOnFoot__PlayIdleAnimations:
sub esp, 020h
push ebx
push ebp
mov ebp, dword ptr [esp + 02Ch]
push edi
mov edi, ecx
mov ecx, ebp
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ebx, eax
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
test eax, eax
je short loc_6872eb
mov eax, dword ptr ds:[unk_b7cf28]
test eax, eax
jne near ptr loc_687519
loc_6872eb:
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne short loc_687341
test dword ptr [ebp + 046Ch], 04000000h
jne short loc_687341
test byte ptr [ebp + 0478h], 2
jne short loc_687341
mov ecx, dword ptr [ebp + 047Ch]
push 0
call near ptr _ZNK16CPedIntelligence11GetTaskHoldEb
test eax, eax
jne short loc_687341
cmp word ptr [ebx + 010Eh], ax
jne short loc_687341
cmp dword ptr [ebp + 0534h], 1
jg short loc_687341
mov eax, dword ptr [ebp + 04D4h]
cmp eax, 036h
je short loc_687348
cmp eax, 037h
je short loc_687348
cmp eax, 038h
je short loc_687348
loc_687341:
mov ecx, ebx
call near ptr CPad__SetTouched
loc_687348:
push esi
mov esi, dword ptr [edi + 8]
mov eax, 031h
shl esi, 5
mov ecx, ebx
mov dword ptr [esp + 010h], 0105h
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], 0106h
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], 0107h
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 028h], 0108h
mov dword ptr [esp + 02Ch], eax
add esi, offset _ZN12CAnimManager14ms_aAnimBlocksE
call near ptr CPad__GetLastTouched
mov ebx, eax
cmp ebx, 02710h
jle near ptr loc_6874c0
mov eax, dword ptr [edi + 8]
add eax, 063E7h
push 2
push eax
call near ptr _ZN10CStreaming12RequestModelEii
mov al, byte ptr [esi + 010h]
add esp, 8
test al, al
je near ptr loc_687518
mov ecx, dword ptr [ebp + 018h]
push ecx
call near ptr _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump
mov edi, eax
add esp, 4
test edi, edi
je short loc_68740d
nop
loc_6873d0:
mov ecx, dword ptr [edi + 014h]
sub ecx, offset _ZN12CAnimManager14ms_aAnimationsE
mov eax, 02AAAAAABh
imul ecx
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [esi + 014h]
cmp edx, eax
jl short loc_6873fe
mov ecx, dword ptr [esi + 018h]
add ecx, eax
cmp edx, ecx
jl near ptr loc_687518
loc_6873fe:
push edi
call near ptr _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation
mov edi, eax
add esp, 4
test edi, edi
jne short loc_6873d0
loc_68740d:
test byte ptr [ebp + 046Ch], 0Ch
jne near ptr loc_687518
mov ecx, dword ptr ds:[unk_c19664]
mov edx, ebx
sub edx, ecx
cmp edx, 04E20h
jle near ptr loc_687518
loc_687430:
push 4
push 0
call near ptr random
mov esi, eax
mov eax, dword ptr ds:[unk_8d2fec]
add esp, 8
cmp eax, esi
je short loc_687430
mov ecx, dword ptr [esp + esi*8 + 010h]
mov edx, dword ptr [esp + esi*8 + 014h]
mov eax, dword ptr [ebp + 018h]
push 041000000h
push ecx
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
or byte ptr [eax + 02Fh], 2
push 012Fh
mov dword ptr ds:[unk_c19664], ebx
mov dword ptr ds:[unk_8d2fec], esi
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 014h
fnstsw ax
test ah, 044h
jnp near ptr loc_687518
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], 0124F80h
jbe near ptr loc_687518
push 0
push 0
push 0
push 03E4CCCCDh
push 0
push 0150h
mov ecx, ebp
call near ptr _ZN4CPed3SayEtjfhhh
pop esi
pop edi
pop ebp
pop ebx
add esp, 020h
ret 4
loc_6874c0:
mov al, byte ptr [esi + 010h]
test al, al
je short loc_68750e
mov eax, dword ptr [edi + 8]
add eax, 063E7h
push eax
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
mov ecx, dword ptr [ebp + 018h]
push ecx
call near ptr _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump
add esp, 8
test eax, eax
je short loc_68750e
mov esi, 0C1000000h
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6874f0:
xor edx, edx
mov dx, word ptr [eax + 02Eh]
shr edx, 9
test dl, 1
je short loc_687501
mov dword ptr [eax + 01Ch], esi
loc_687501:
push eax
call near ptr _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation
add esp, 4
test eax, eax
jne short loc_6874f0
loc_68750e:
mov dword ptr ds:[unk_c19664], 0
loc_687518:
pop esi
loc_687519:
pop edi
pop ebp
pop ebx
add esp, 020h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
