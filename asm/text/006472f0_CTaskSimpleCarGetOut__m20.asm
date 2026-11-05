.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed19SetPedPositionInCarEv:near
extern fZero:byte
extern sub_6513a0:near
public CTaskSimpleCarGetOut__m20
public loc_64731e
.text segment byte public use32 'CODE'
CTaskSimpleCarGetOut__m20:
mov edx, dword ptr [ecx + 0Ch]
test edx, edx
je short loc_64731e
fld dword ptr [edx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_64731e
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [ecx + 01Ch]
push edx
mov edx, dword ptr [esp + 8]
push eax
push edx
call near ptr sub_6513a0
mov al, 1
ret 4
loc_64731e:
mov ecx, dword ptr [esp + 4]
call near ptr _ZN4CPed19SetPedPositionInCarEv
mov al, 1
ret 4
db 090h,090h,090h,090h
.text ends
end
