.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN14CDamageManager14SetWheelStatusEij:near
extern _ZN14CDamageManager17ResetDamageStatusEv:near
extern _ZN17CVehicleModelInfo25HideAllComponentsAtomicCBEP8RpAtomicPv:near
public _ZN9CQuadBike3FixEv
.text segment byte public use32 'CODE'
_ZN9CQuadBike3FixEv:
push esi
push edi
mov edi, ecx
lea esi, [edi + 05A0h]
mov ecx, esi
call near ptr _ZN14CDamageManager17ResetDamageStatusEv
push 4
push 2
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 3
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 4
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 5
mov ecx, esi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
mov cl, byte ptr [edi + 042Ah]
mov eax, dword ptr [edi + 018h]
push 2
and cl, 0FEh
push offset _ZN17CVehicleModelInfo25HideAllComponentsAtomicCBEP8RpAtomicPv
push eax
mov byte ptr [edi + 042Ah], cl
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
push 0
push 0
mov ecx, esi
call near ptr _ZN14CDamageManager14SetWheelStatusEij
push 0
push 1
mov ecx, esi
call near ptr _ZN14CDamageManager14SetWheelStatusEij
push 0
push 2
mov ecx, esi
call near ptr _ZN14CDamageManager14SetWheelStatusEij
push 0
push 3
mov ecx, esi
call near ptr _ZN14CDamageManager14SetWheelStatusEij
pop edi
pop esi
ret
db 090h,090h
.text ends
end
