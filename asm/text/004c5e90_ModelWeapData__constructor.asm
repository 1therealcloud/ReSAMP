.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CWeaponModelInfoC2Ev:near
extern _ZN16CWeaponModelInfoD2Ev:near
extern __vector_constructor:near
public ModelWeapData__constructor
.text segment byte public use32 'CODE'
ModelWeapData__constructor:
push esi
push offset _ZN16CWeaponModelInfoD2Ev
push offset _ZN16CWeaponModelInfoC2Ev
push 033h
mov esi, ecx
push 028h
lea eax, [esi + 4]
push eax
call near ptr __vector_constructor
mov dword ptr [esi], 0
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
