.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern sub_648330:near
extern sub_64c190:near
extern unk_859b58:byte
public CTask_86EF0C__m1C
public loc_64e192
public loc_64e1ee
public loc_64e206
public loc_64e221
public loc_64e24a
public loc_64e283
public loc_64e28b
.text segment byte public use32 'CODE'
CTask_86EF0C__m1C:
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_64e192
mov al, 1
pop esi
pop ecx
ret 4
loc_64e192:
mov al, byte ptr [esi + 8]
test al, al
push edi
je short loc_64e206
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 018h]
push 027h
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne near ptr loc_64e28b
mov ecx, dword ptr [edi + 018h]
push 024h
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne near ptr loc_64e28b
mov al, byte ptr [esi + 019h]
test al, al
push 0447A0000h
je short loc_64e1ee
mov edx, dword ptr [edi + 018h]
push 027h
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
pop edi
xor al, al
pop esi
pop ecx
ret 4
loc_64e1ee:
mov eax, dword ptr [edi + 018h]
push 024h
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
pop edi
xor al, al
pop esi
pop ecx
ret 4
loc_64e206:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_64e221
mov ecx, dword ptr [esp + 010h]
push ecx
mov ecx, esi
call near ptr sub_64c190
pop edi
xor al, al
pop esi
pop ecx
ret 4
loc_64e221:
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [edi + 046Ch]
test ch, 1
je short loc_64e28b
fld dword ptr [eax + 020h]
fcomp dword ptr ds:[unk_859b58]
fnstsw ax
test ah, 041h
jne short loc_64e24a
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [edx + 014h], 2
loc_64e24a:
mov al, byte ptr [esi + 018h]
test al, al
je short loc_64e283
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
call near ptr sub_648330
mov eax, dword ptr [esi + 0Ch]
fld dword ptr [eax + 020h]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [ecx]
push ecx
fstp dword ptr [esp]
push eax
mov eax, dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esi + 014h]
push eax
push edi
call dword ptr [edx + 070h]
loc_64e283:
pop edi
xor al, al
pop esi
pop ecx
ret 4
loc_64e28b:
pop edi
mov al, 1
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
