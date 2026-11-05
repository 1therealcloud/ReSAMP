.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity11GetColModelEv:near
extern _ZN9CPhysical13ApplyFrictionEfR9CColPoint:near
extern _ZN9CPhysical14ApplyCollisionEP7CEntityR9CColPointRf:near
extern fZero:byte
public _ZN9CPhysical20ApplyScriptCollisionE7CVectorffPS0_
public loc_546f12
public loc_546f1e
public loc_546f21
public loc_546f8b
public loc_546fd9
.text segment byte public use32 'CODE'
_ZN9CPhysical20ApplyScriptCollisionE7CVectorffPS0_:
sub esp, 04Ch
mov edx, dword ptr [esp + 054h]
push esi
mov esi, ecx
mov eax, dword ptr [esi + 09Ch]
mov ecx, dword ptr [esp + 054h]
mov dword ptr [esp + 8], eax
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [esp + 03Ch], eax
mov eax, dword ptr [esp + 068h]
test eax, eax
mov dword ptr [esp + 4], 0
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 038h], edx
je short loc_546f12
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
jmp short loc_546f8b
loc_546f12:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_546f1e
add eax, 030h
jmp short loc_546f21
loc_546f1e:
lea eax, [esi + 4]
loc_546f21:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], ecx
mov ecx, esi
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [eax + 024h]
fld dword ptr [esp + 054h]
fmul st(0), st(1)
fld dword ptr [esp + 058h]
fmul st(0), st(2)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 05Ch]
fmul st(0), st(2)
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 0Ch]
fsub st(0), st(1)
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 014h]
mov eax, dword ptr [esp + 014h]
loc_546f8b:
mov dword ptr [esp + 028h], edx
lea edx, [esp + 4]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [esp + 060h]
mov dword ptr [esp + 02Ch], eax
push edx
lea eax, [esp + 028h]
push eax
mov dword ptr [esi + 09Ch], ecx
push esi
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyCollisionEP7CEntityR9CColPointRf
test al, al
je short loc_546fd9
fld dword ptr [esp + 064h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_546fd9
mov edx, dword ptr [esp + 064h]
lea ecx, [esp + 024h]
push ecx
push edx
mov ecx, esi
call near ptr _ZN9CPhysical13ApplyFrictionEfR9CColPoint
loc_546fd9:
mov eax, dword ptr [esp + 8]
fld dword ptr [esp + 4]
mov dword ptr [esi + 09Ch], eax
pop esi
add esp, 04Ch
ret 018h
db 090h,090h
.text ends
end
