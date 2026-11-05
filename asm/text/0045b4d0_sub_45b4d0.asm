.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN21CAnimBlendAssociation14SetCurrentTimeEf:near
extern dummy_4CEBA0:near
extern fZero:byte
extern sub_4d6820:near
extern unk_859c24:byte
extern unk_859c28:byte
extern unk_859c2c:byte
public sub_45b4d0
public loc_45b4fb
public loc_45b529
public loc_45b53a
public loc_45b5ff
public loc_45b61d
public loc_45b65a
public loc_45b71d
.text segment byte public use32 'CODE'
sub_45b4d0:
push ecx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov cx, word ptr [edi]
cmp cx, 3
ja short loc_45b4fb
mov ebp, dword ptr [esp + 014h]
mov edx, dword ptr [ebp + 018h]
movzx eax, cx
mov ecx, dword ptr [ebp + 04D4h]
push 042C80000h
push eax
push ecx
push edx
jmp short loc_45b53a
loc_45b4fb:
movzx eax, byte ptr [edi + 4]
mov esi, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea edx, [eax + eax*4]
mov edx, dword ptr [esi + edx*4]
test edx, edx
je short loc_45b529
cmp byte ptr [edx + 010h], 0
je short loc_45b529
mov ebp, dword ptr [esp + 014h]
mov edx, dword ptr [ebp + 018h]
push 042C80000h
movzx ecx, cx
push ecx
push eax
push edx
jmp short loc_45b53a
loc_45b529:
mov ebp, dword ptr [esp + 014h]
mov eax, dword ptr [ebp + 018h]
push 042C80000h
push 0
push 0
push eax
loc_45b53a:
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
movzx ecx, byte ptr [edi + 2]
mov dword ptr [esp + 024h], ecx
add esp, 010h
mov esi, eax
fild dword ptr [esp + 014h]
push ecx
mov ecx, esi
fmul dword ptr ds:[unk_859c2c]
fstp dword ptr [esp]
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
movzx edx, byte ptr [edi + 3]
mov dword ptr [esp + 014h], edx
push 03F800000h
push 03F800000h
fild dword ptr [esp + 01Ch]
mov ecx, esi
fmul dword ptr ds:[unk_859c28]
fstp dword ptr [esi + 024h]
call near ptr dummy_4CEBA0
mov dword ptr [esi + 030h], 0
mov cl, byte ptr [edi + 0Ah]
test cl, cl
je near ptr loc_45b65a
mov ax, word ptr [edi + 6]
test ax, ax
je near ptr loc_45b65a
db 066h,03Dh,03h,00h ; cmp ax, 3
movzx edx, byte ptr [edi + 8]
mov dword ptr [esp + 014h], edx
movzx edx, byte ptr [edi + 9]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], edx
movzx ecx, cl
fmul dword ptr ds:[unk_859c2c]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], ecx
fmul dword ptr ds:[unk_859c28]
fstp dword ptr [esp + 0Ch]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859c24]
fstp dword ptr [esp + 014h]
ja short loc_45b5ff
movzx edx, ax
mov eax, dword ptr [ebp + 04D4h]
push 042C80000h
push edx
push eax
jmp short loc_45b61d
loc_45b5ff:
movzx ecx, byte ptr [edi + 0Bh]
mov esi, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea edx, [ecx + ecx*4]
cmp dword ptr [esi + edx*4 + 8], 0
jle short loc_45b65a
movzx eax, ax
push 042C80000h
push eax
push ecx
loc_45b61d:
mov ecx, dword ptr [ebp + 018h]
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov esi, eax
add esp, 010h
test esi, esi
je short loc_45b65a
mov edx, dword ptr [esp + 018h]
push edx
mov ecx, esi
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 0Ch]
push 03F800000h
push ecx
mov ecx, esi
mov dword ptr [esi + 024h], eax
call near ptr dummy_4CEBA0
mov dword ptr [esi + 030h], 0
loc_45b65a:
mov edx, dword ptr [ebp + 018h]
push 010h
push edx
call near ptr sub_4d6820
mov dx, word ptr [edi + 0Ch]
add esp, 8
test dx, dx
je near ptr loc_45b71d
movzx eax, byte ptr [edi + 0Eh]
movzx ecx, byte ptr [edi + 0Fh]
mov dword ptr [esp + 014h], eax
movzx eax, byte ptr [edi + 010h]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], ecx
fmul dword ptr ds:[unk_859c2c]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 014h]
mov dword ptr [esp + 014h], eax
fmul dword ptr ds:[unk_859c28]
fstp dword ptr [esp + 0Ch]
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859c24]
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_45b71d
cmp dx, 3
je short loc_45b71d
movzx eax, byte ptr [edi + 011h]
mov esi, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea ecx, [eax + eax*4]
mov ecx, dword ptr [esi + ecx*4]
test ecx, ecx
je short loc_45b71d
cmp byte ptr [ecx + 010h], 0
je short loc_45b71d
movzx edx, dx
push 0447A0000h
push edx
push eax
mov eax, dword ptr [ebp + 018h]
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov ecx, dword ptr [esp + 028h]
add esp, 010h
mov esi, eax
push ecx
mov ecx, esi
call near ptr _ZN21CAnimBlendAssociation14SetCurrentTimeEf
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 024h], edx
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], 0
loc_45b71d:
pop edi
pop esi
pop ebp
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
