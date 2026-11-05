.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN9CMessages10AddMessageEPKcPtjtb:near
extern unk_858b8c:byte
extern unk_977bb8:byte
extern unk_977bbc:byte
extern unk_977bc0:byte
extern unk_977bc4:byte
extern unk_977bc8:byte
public _Z13PhonePickUpCBP21CAnimBlendAssociationPv
public loc_453e52
public loc_453e70
public loc_453ea9
public loc_453eb9
public loc_453f18
public loc_453f23
.text segment byte public use32 'CODE'
_Z13PhonePickUpCBP21CAnimBlendAssociationPv:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
xor esi, esi
lea edi, [ebp + 0Ch]
mov ebx, 6
loc_453e52:
mov eax, dword ptr [edi]
test eax, eax
je short loc_453e70
push 1
push 0
push 0BB8h
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
add esi, 0BB8h
loc_453e70:
add edi, 4
dec ebx
jne short loc_453e52
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
movzx eax, si
add eax, ecx
mov dword ptr ds:[unk_977bc8], eax
cmp dword ptr [ebp + 02Ch], 4
mov byte ptr ds:[unk_977bc4], 1
mov dword ptr ds:[unk_977bc0], ebp
mov byte ptr ds:[unk_977bbc], 0
jne short loc_453ea9
mov dword ptr [ebp + 02Ch], 7
jmp short loc_453eb9
loc_453ea9:
mov dword ptr [ebp + 02Ch], 8
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebp + 024h], ecx
loc_453eb9:
mov eax, dword ptr ds:[unk_977bb8]
push 041000000h
mov dword ptr [eax + 0534h], 1
mov edx, dword ptr [eax + 04D4h]
mov eax, dword ptr [eax + 018h]
push 3
push edx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov ecx, dword ptr [esp + 024h]
fld dword ptr [ecx + 018h]
add esp, 010h
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_453f23
mov eax, dword ptr ds:[unk_977bb8]
xor esi, esi
cmp eax, esi
je short loc_453f18
mov edx, dword ptr [eax + 018h]
push 041000000h
push 093h
push esi
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_453f18:
pop edi
mov dword ptr ds:[unk_977bb8], esi
pop esi
pop ebp
pop ebx
ret
loc_453f23:
pop edi
pop esi
pop ebp
mov dword ptr ds:[unk_977bb8], 0
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
