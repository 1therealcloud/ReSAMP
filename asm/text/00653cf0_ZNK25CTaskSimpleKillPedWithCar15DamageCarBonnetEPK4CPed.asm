.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile26RemoveBonnetInPedCollisionEv:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _rand:near
extern unk_85862c:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c7c:byte
public _ZNK25CTaskSimpleKillPedWithCar15DamageCarBonnetEPK4CPed
public loc_653db3
public loc_653e12
public loc_653e92
.text segment byte public use32 'CODE'
_ZNK25CTaskSimpleKillPedWithCar15DamageCarBonnetEPK4CPed:
sub esp, 034h
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx + 0594h]
test eax, eax
jne near ptr loc_653e92
call near ptr _ZN11CAutomobile26RemoveBonnetInPedCollisionEv
mov esi, eax
test esi, esi
je near ptr loc_653e92
call near ptr _rand
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c7c]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
mov eax, dword ptr [edi + 8]
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 020h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [eax + 024h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [eax + 028h]
fmul dword ptr ds:[unk_858b8c]
jne short loc_653db3
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax]
fmul dword ptr ds:[unk_858b1c]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b1c]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b1c]
fstp dword ptr [esp + 014h]
fxch st(1)
fadd dword ptr [eax + 044h]
fstp dword ptr [esp + 018h]
fadd dword ptr [eax + 048h]
fld dword ptr [esp + 014h]
fadd dword ptr [eax + 04Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fadd st(0), st(3)
fstp dword ptr [esp + 0Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 02Ch]
jmp short loc_653e12
loc_653db3:
fstp dword ptr [esp + 038h]
fld dword ptr [eax]
fmul dword ptr ds:[unk_858b1c]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b1c]
fld dword ptr [eax + 8]
mov eax, dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b1c]
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax + 044h]
fsub st(0), st(2)
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 048h]
fsub st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [eax + 04Ch]
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
fadd st(0), st(3)
fstp dword ptr [esp + 0Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 038h]
loc_653e12:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
lea ecx, [esi + 044h]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [edi + 8]
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 020h]
add eax, 010h
fmul dword ptr ds:[unk_85862c]
sub esp, 0Ch
mov ecx, esp
sub esp, 0Ch
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 014h]
fmul dword ptr ds:[unk_85862c]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 018h]
mov edx, dword ptr [eax]
fmul dword ptr ds:[unk_85862c]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 028h]
mov ecx, esp
mov dword ptr [ecx], edx
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_653e92:
pop edi
pop esi
add esp, 034h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
