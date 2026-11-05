.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_640be0:near
extern _rand:near
extern fMinusOne:byte
extern fOne:byte
extern sub_63b540:near
extern unk_858b8c:byte
extern unk_858c7c:byte
public sub_640be0
public loc_640c63
public loc_640cb2
public loc_640d28
public loc_640d2e
public loc_640dbb
public loc_640dbe
public loc_640e21
public loc_640e29
public loc_640e2b
.text segment byte public use32 'CODE'
sub_640be0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_640be0
push eax
mov dword ptr fs:[0], esp
sub esp, 028h
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 03Ch]
xor eax, eax
cmp ecx, 0384h
jg near ptr loc_640e21
je near ptr loc_640cb2
sub ecx, 02C0h
je short loc_640c63
sub ecx, 5
jne near ptr loc_640e2b
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
test eax, eax
mov dword ptr [esp + 034h], 1
je near ptr loc_640e29
mov ecx, dword ptr [esi + 0Ch]
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
pop esi
mov ecx, dword ptr [esp + 028h]
mov dword ptr fs:[0], ecx
add esp, 034h
ret 8
loc_640c63:
mov edx, dword ptr [esp + 040h]
push edx
mov ecx, esi
call near ptr sub_63b540
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
test eax, eax
mov dword ptr [esp + 034h], 0
je near ptr loc_640e29
mov ecx, dword ptr [esi + 0Ch]
push 0
push 1
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
pop esi
mov ecx, dword ptr [esp + 028h]
mov dword ptr fs:[0], ecx
add esp, 034h
ret 8
loc_640cb2:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 014h]
lea ecx, [eax + 010h]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 010h], edx
call near ptr _rand
mov dword ptr [esp + 03Ch], eax
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c7c]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 03Ch]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c7c]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_640d28
fld dword ptr ds:[fOne]
jmp short loc_640d2e
loc_640d28:
fld dword ptr ds:[fMinusOne]
loc_640d2e:
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 03Ch]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
mov ecx, dword ptr [esp + 040h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
fmul dword ptr ds:[unk_858c7c]
fadd dword ptr ds:[fOne]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 03Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 8]
fmul st(0), st(2)
fld dword ptr [esp + 0Ch]
fmul st(0), st(3)
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fmul st(0), st(3)
fstp dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 028h]
je short loc_640dbb
add eax, 030h
jmp short loc_640dbe
loc_640dbb:
lea eax, [ecx + 4]
loc_640dbe:
fld dword ptr [esp + 020h]
push 030h
fadd dword ptr [eax]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 028h]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [eax + 8]
fstp dword ptr [esp + 02Ch]
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 040h], eax
test eax, eax
mov dword ptr [esp + 034h], 2
je short loc_640e29
push 0
push 0
push 03FC00000h
lea ecx, [esp + 02Ch]
push ecx
push 4
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
pop esi
mov ecx, dword ptr [esp + 028h]
mov dword ptr fs:[0], ecx
add esp, 034h
ret 8
loc_640e21:
cmp ecx, 0516h
jne short loc_640e2b
loc_640e29:
xor eax, eax
loc_640e2b:
mov ecx, dword ptr [esp + 02Ch]
pop esi
mov dword ptr fs:[0], ecx
add esp, 034h
ret 8
db 090h,090h,090h
.text ends
end
