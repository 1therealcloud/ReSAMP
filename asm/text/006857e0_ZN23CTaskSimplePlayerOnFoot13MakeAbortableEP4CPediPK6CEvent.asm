.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN14CWeaponEffects14ClearCrossHairEi:near
extern _ZN7CCamera21ClearPlayerWeaponModeEv:near
extern _ZN7CCamera24Using1stPersonWeaponModeEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
public _ZN23CTaskSimplePlayerOnFoot13MakeAbortableEP4CPediPK6CEvent
public loc_685824
public loc_68585f
public loc_68588f
public loc_6858aa
public loc_6858ae
public loc_6858e8
public loc_685917
public loc_685933
public loc_68594d
public loc_68596a
public loc_685990
public loc_685997
public loc_685998
.text segment byte public use32 'CODE'
_ZN23CTaskSimplePlayerOnFoot13MakeAbortableEP4CPediPK6CEvent:
mov eax, dword ptr [esp + 8]
push ebx
push esi
xor bl, bl
cmp eax, 2
push edi
mov edi, dword ptr [esp + 018h]
jne short loc_685824
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 0480h]
push 0447A0000h
mov dword ptr [eax + 014h], 0
mov ecx, dword ptr [esi + 04D4h]
mov edx, dword ptr [esi + 018h]
push 3
push ecx
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov bl, 1
jmp near ptr loc_6858e8
loc_685824:
cmp eax, 1
jne near ptr loc_685998
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_6858aa
test edi, edi
je short loc_6858ae
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
cmp eax, 03Dh
jge short loc_68585f
pop edi
xor bl, bl
pop esi
mov al, bl
pop ebx
ret 0Ch
loc_68585f:
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 9
jne short loc_6858ae
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03FAh
je short loc_68588f
test byte ptr [edi + 025h], 2
je short loc_6858aa
loc_68588f:
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
push edi
push 1
push esi
mov ecx, eax
call dword ptr [edx + 018h]
loc_6858aa:
mov bl, 1
jmp short loc_6858e8
loc_6858ae:
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_6858aa
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
push edi
push 1
push esi
mov ecx, eax
call dword ptr [edx + 018h]
mov bl, al
cmp bl, 1
jne near ptr loc_685998
loc_6858e8:
mov eax, dword ptr [esi + 071Ch]
test eax, eax
push ebp
lea ebp, [esi + 071Ch]
jne short loc_685917
mov eax, dword ptr [esi + 0480h]
test byte ptr [eax + 034h], 8
jne short loc_685917
mov ecx, offset TheCamera
call near ptr _ZN7CCamera24Using1stPersonWeaponModeEv
test al, al
je near ptr loc_685997
loc_685917:
test edi, edi
je short loc_685997
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 9
je short loc_685933
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 042h
jne short loc_685997
loc_685933:
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 9
jne short loc_68596a
mov al, byte ptr [edi + 040h]
test al, al
je short loc_68594d
mov al, byte ptr [edi + 0Ch]
test al, al
jne short loc_68596a
loc_68594d:
mov eax, dword ptr [esi + 0FCh]
test eax, eax
jne short loc_685997
test byte ptr [edi + 025h], 2
jne short loc_68596a
mov edi, dword ptr [edi + 01Ch]
cmp edi, 02Fh
jle short loc_685997
cmp edi, 034h
je short loc_685997
loc_68596a:
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21ClearPlayerWeaponModeEv
mov eax, dword ptr [esi + 0598h]
push eax
call near ptr _ZN14CWeaponEffects14ClearCrossHairEi
mov ecx, dword ptr [ebp]
add esp, 4
test ecx, ecx
je short loc_685990
push ebp
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_685990:
mov dword ptr [ebp], 0
loc_685997:
pop ebp
loc_685998:
pop edi
pop esi
mov al, bl
pop ebx
ret 0Ch
.text ends
end
