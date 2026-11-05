.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN16CTaskSimpleInAirC2Ebbb:near
extern _ZN5CTasknwEj:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _eh_handler_679120:near
extern unk_8d2f10:byte
extern unk_8d2f14:byte
extern unk_8d2f18:byte
public CTaskComplex_870520__m24
public loc_679182
public loc_67918c
public loc_6791cf
public loc_6791d8
public loc_6791e1
public loc_6791ea
public def_6791C8
public loc_679211
public loc_67924b
public jpt_6791C8
.text segment byte public use32 'CODE'
CTaskComplex_870520__m24:
push -1
push offset _eh_handler_679120
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
fld dword ptr ds:[unk_8d2f18]
push esi
mov esi, ecx
lea eax, [esi + 0Ch]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 4], ecx
fmul dword ptr [esp + 4]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], eax
mov al, byte ptr [esi + 021h]
fstp dword ptr [esp + 4]
test al, 8
fld dword ptr ds:[unk_8d2f18]
fmul dword ptr [esp + 8]
push edi
fstp dword ptr [esp + 0Ch]
je short loc_679182
mov ecx, dword ptr ds:[unk_8d2f14]
mov dword ptr [esp + 010h], ecx
jmp short loc_67918c
loc_679182:
mov edx, dword ptr ds:[unk_8d2f10]
mov dword ptr [esp + 010h], edx
loc_67918c:
mov edi, dword ptr [esp + 024h]
mov eax, dword ptr [edi + 046Ch]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
and eax, 0FFFFFFFEh
mov dword ptr [edi + 046Ch], eax
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
movzx eax, byte ptr [esi + 020h]
cmp eax, 3
db 077h,029h ; ja 0x6791f1
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x679260]
dd offset jpt_6791C8
loc_6791cf:
mov dword ptr [esi + 018h], 01Ah
jmp short def_6791C8
loc_6791d8:
mov dword ptr [esi + 018h], 01Bh
jmp short def_6791C8
loc_6791e1:
mov dword ptr [esi + 018h], 018h
jmp short def_6791C8
loc_6791ea:
mov dword ptr [esi + 018h], 019h
def_6791C8:
mov esi, dword ptr [esi + 018h]
test esi, esi
jl short loc_679211
cmp esi, 4
jge short loc_679211
mov edx, dword ptr [edi + 018h]
push 0447A0000h
push esi
push 0
push edx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
loc_679211:
push 03Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_67924b
push 0
push 1
push 0
mov ecx, eax
call near ptr _ZN16CTaskSimpleInAirC2Ebbb
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 018h
ret 4
loc_67924b:
mov ecx, dword ptr [esp + 014h]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 018h
ret 4
jpt_6791C8:
dd offset loc_6791cf
dd offset loc_6791d8
dd offset loc_6791e1
dd offset loc_6791ea
.text ends
end
