.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZTV23CTaskComplexUseSwatRope:byte
public _ZN23CTaskComplexUseSwatRopeC2Ei
.text segment byte public use32 'CODE'
_ZN23CTaskComplexUseSwatRopeC2Ei:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov cl, byte ptr [esi + 014h]
mov dword ptr [esi + 0Ch], eax
xor eax, eax
mov dword ptr [esi + 010h], eax
and cl, 0FEh
mov dword ptr [esi + 018h], eax
mov dword ptr [esi], offset _ZTV23CTaskComplexUseSwatRope
mov byte ptr [esi + 014h], cl
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
