.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern sub_5ded10:near
public sub_64f720
public loc_64f75b
public loc_64f796
public loc_64f7bb
public loc_64f7d3
public loc_64f80e
public loc_64f838
public loc_64f83c
.text segment byte public use32 'CODE'
sub_64f720:
mov al, byte ptr [esp + 0Ch]
test al, al
push esi
mov esi, dword ptr [esp + 8]
mov ecx, esi
je near ptr loc_64f7d3
mov eax, dword ptr [esi]
call dword ptr [eax + 0BCh]
test eax, eax
je short loc_64f75b
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0BCh]
mov eax, dword ptr [eax]
push 0447A0000h
push 0C2h
push eax
jmp near ptr loc_64f83c
loc_64f75b:
cmp dword ptr [esi + 0590h], 5
push 0447A0000h
jne short loc_64f796
mov edx, dword ptr [esi + 0384h]
mov eax, dword ptr [edx + 0CCh]
test ah, 4
mov esi, dword ptr [esp + 010h]
jne short loc_64f7bb
mov ecx, dword ptr [esi + 018h]
push 051h
push 0
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov ecx, esi
pop esi
jmp near ptr sub_5ded10
loc_64f796:
test byte ptr [esi + 0429h], 8
mov esi, dword ptr [esp + 010h]
je short loc_64f7bb
mov edx, dword ptr [esi + 018h]
push 03Dh
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov ecx, esi
pop esi
jmp near ptr sub_5ded10
loc_64f7bb:
mov eax, dword ptr [esi + 018h]
push 03Ch
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov ecx, esi
pop esi
jmp near ptr sub_5ded10
loc_64f7d3:
mov edx, dword ptr [esi]
call dword ptr [edx + 0BCh]
test eax, eax
je short loc_64f80e
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0BCh]
mov ecx, dword ptr [eax]
mov esi, dword ptr [esp + 0Ch]
mov edx, dword ptr [esi + 018h]
push 0447A0000h
push 0C2h
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov ecx, esi
pop esi
jmp near ptr sub_5ded10
loc_64f80e:
test byte ptr [esi + 0429h], 8
push 0447A0000h
je short loc_64f838
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 018h]
push 041h
push 0
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov ecx, esi
pop esi
jmp near ptr sub_5ded10
loc_64f838:
push 040h
push 0
loc_64f83c:
mov esi, dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 018h]
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov ecx, esi
pop esi
jmp near ptr sub_5ded10
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
