.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN4CPed18RestoreHeadingRateEv:near
public _ZN15CTaskSimpleSwim13MakeAbortableEP4CPediPK6CEvent
public loc_68b15f
public loc_68b166
public loc_68b179
public loc_68b180
public loc_68b1ae
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleSwim13MakeAbortableEP4CPediPK6CEvent:
cmp dword ptr [esp + 8], 2
push esi
push edi
mov edi, ecx
jne short loc_68b180
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 04D4h]
mov ecx, dword ptr [esi + 018h]
push 0447A0000h
push 3
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
mov dword ptr [esi + 0534h], 1
mov dword ptr [esi + 0538h], 1
mov eax, dword ptr [edi + 0Ch]
add esp, 010h
cmp eax, 0BFh
je short loc_68b15f
mov edx, dword ptr [esi + 018h]
push eax
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_68b15f
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_68b15f:
mov ecx, esi
call near ptr _ZN4CPed18RestoreHeadingRateEv
loc_68b166:
mov ecx, dword ptr [edi + 05Ch]
test ecx, ecx
je short loc_68b179
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [edi + 05Ch], 0
loc_68b179:
pop edi
mov al, 1
pop esi
ret 0Ch
loc_68b180:
mov esi, dword ptr [esp + 014h]
test esi, esi
je short loc_68b1ae
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
cmp eax, 047h
jge short loc_68b166
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 9
jne short loc_68b1ae
mov al, byte ptr [esi + 040h]
test al, al
je short loc_68b1ae
mov al, byte ptr [esi + 0Ch]
test al, al
jne short loc_68b166
loc_68b1ae:
pop edi
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
