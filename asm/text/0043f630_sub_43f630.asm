.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:near
extern unk_858b8c:byte
public sub_43f630
public loc_43f6a3
public loc_43f6c1
public loc_43f6c4
public loc_43f703
public loc_43f705
public loc_43f70a
.text segment byte public use32 'CODE'
sub_43f630:
sub esp, 01A4h
mov eax, dword ptr [esp + 01ACh]
push esi
mov dword ptr [esp + 4], eax
mov eax, dword ptr [esp + 01ACh]
fld dword ptr [eax + 010h]
mov ecx, dword ptr [eax + 018h]
fadd dword ptr [eax + 8]
xor esi, esi
push esi
push 1
push esi
push esi
fmul dword ptr ds:[unk_858b8c]
push esi
lea edx, [esp + 02Ch]
fstp dword ptr [esp + 020h]
push edx
fld dword ptr [eax + 014h]
push 064h
fadd dword ptr [eax + 0Ch]
lea eax, [esp + 024h]
push eax
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [esp + 01D0h]
push esi
fmul dword ptr ds:[unk_858b8c]
push ecx
lea edx, [esp + 034h]
push edx
fstp dword ptr [esp + 03Ch]
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
mov edx, dword ptr [esp + 034h]
add esp, 02Ch
test dx, dx
je short loc_43f70a
loc_43f6a3:
dec edx
movsx eax, dx
mov ecx, dword ptr [esp + eax*4 + 018h]
mov dword ptr [esp + 8], edx
test byte ptr [ecx + 040h], 020h
je short loc_43f705
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_43f6c1
add eax, 030h
jmp short loc_43f6c4
loc_43f6c1:
lea eax, [ecx + 4]
loc_43f6c4:
fld dword ptr [esp + 0Ch]
fsub dword ptr [eax]
fld dword ptr [esp + 010h]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 014h]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_43f703
fstp dword ptr [esp + 4]
mov esi, ecx
jmp short loc_43f705
loc_43f703:
fstp st(0)
loc_43f705:
test dx, dx
jne short loc_43f6a3
loc_43f70a:
mov eax, esi
pop esi
add esp, 01A4h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
