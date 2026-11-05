.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZTV24CTaskComplexInAirAndLand:byte
public _ZN24CTaskComplexInAirAndLandC2Ebb
.text segment byte public use32 'CODE'
_ZN24CTaskComplexInAirAndLandC2Ebb:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov al, byte ptr [esp + 8]
mov cl, byte ptr [esp + 0Ch]
mov byte ptr [esi + 0Ch], al
mov dword ptr [esi], offset _ZTV24CTaskComplexInAirAndLand
mov byte ptr [esi + 0Dh], cl
mov byte ptr [esi + 0Eh], 0
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
