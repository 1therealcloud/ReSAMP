.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation:near
extern _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump:near
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
public _sub_5DFCE0
public loc_5dfd01
public loc_5dfd32
public loc_5dfd41
.text segment byte public use32 'CODE'
_sub_5DFCE0:
mov eax, dword ptr [esp + 8]
push esi
push edi
push eax
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
mov ecx, dword ptr [esp + 010h]
push ecx
mov edi, eax
call near ptr _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump
mov esi, eax
add esp, 8
test esi, esi
je short loc_5dfd41
loc_5dfd01:
mov ecx, dword ptr [esi + 014h]
sub ecx, offset _ZN12CAnimManager14ms_aAnimationsE
mov eax, 02AAAAAABh
imul ecx
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [edi + 014h]
cmp edx, eax
jl short loc_5dfd32
mov ecx, dword ptr [edi + 018h]
add ecx, eax
cmp edx, ecx
jge short loc_5dfd32
mov dword ptr [esi + 01Ch], 0C47A0000h
loc_5dfd32:
push esi
call near ptr _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation
mov esi, eax
add esp, 4
test esi, esi
jne short loc_5dfd01
loc_5dfd41:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
