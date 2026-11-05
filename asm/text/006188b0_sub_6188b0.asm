.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern sub_618800:near
public sub_6188b0
public loc_618901
public loc_618908
.text segment byte public use32 'CODE'
sub_6188b0:
push esi
mov esi, dword ptr [esp + 8]
push edi
push 041A00000h
push esi
mov edi, ecx
call near ptr sub_618800
test al, al
je short loc_618901
test dword ptr [esi + 0474h], 0400000h
je short loc_618908
mov eax, dword ptr [esi + 047Ch]
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_618901
push 0
mov ecx, eax
call near ptr _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi
test eax, eax
je short loc_618901
push 0FAh
push esi
mov ecx, edi
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_618901:
pop edi
xor al, al
pop esi
ret 4
loc_618908:
mov eax, dword ptr [esi + 0528h]
shr eax, 4
test al, 1
jne short loc_618901
mov ecx, dword ptr [esi + 018h]
push 012Bh
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_618901
mov edx, dword ptr [esi + 018h]
push 012Ch
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_618901
mov eax, dword ptr [esi + 018h]
push 012Dh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
jne short loc_618901
mov ecx, dword ptr [esi + 018h]
push 012Eh
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
neg eax
sbb al, al
pop edi
inc al
pop esi
ret 4
.text ends
end
