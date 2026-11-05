.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWeaponC2Ev:near
extern _ZN7CWeaponD2Ev:near
extern __vector_constructor:near
public Weapons_init
.text segment byte public use32 'CODE'
Weapons_init:
push esi
push offset _ZN7CWeaponD2Ev
push offset _ZN7CWeaponC2Ev
push 0Dh
mov esi, ecx
push 01Ch
lea eax, [esi + 014h]
push eax
call near ptr __vector_constructor
mov eax, esi
pop esi
ret
db 090h,090h
.text ends
end
