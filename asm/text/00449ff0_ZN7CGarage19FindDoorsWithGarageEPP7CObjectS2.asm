.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN8CGarages8aGaragesE:byte
extern unk_858b8c:byte
extern unk_85999c:byte
public _ZN7CGarage19FindDoorsWithGarageEPP7CObjectS2_
public loc_44a0b1
public loc_44a0b5
public loc_44a0ea
public loc_44a0ed
public loc_44a12e
public loc_44a142
public loc_44a152
public loc_44a154
public loc_44a15b
public loc_44a164
.text segment byte public use32 'CODE'
_ZN7CGarage19FindDoorsWithGarageEPP7CObjectS2_:
sub esp, 020h
mov eax, dword ptr [esp + 028h]
fld dword ptr ds:[unk_85999c]
mov dword ptr [eax], 0
push ebx
push ebp
mov ebp, dword ptr [esp + 02Ch]
mov dword ptr [ebp], 0
fld dword ptr [ecx]
fld dword ptr [ecx + 4]
mov ebx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
fld dword ptr [ecx + 0Ch]
mov edx, ecx
fld dword ptr [ecx + 010h]
sub edx, offset _ZN8CGarages8aGaragesE
fld dword ptr [ecx + 020h]
mov eax, 04BDA12F7h
fmul dword ptr ds:[unk_858b8c]
imul edx
fxch st(2)
sar edx, 6
fmul st(0), st(2)
mov eax, edx
shr eax, 01Fh
push edi
fstp dword ptr [esp + 014h]
mov edi, dword ptr [ebx + 8]
add edx, eax
test edi, edi
fmul st(0), st(1)
fxch st(1)
mov dword ptr [esp + 0Ch], 047C34FF3h
fstp st(0)
fld dword ptr [esp + 014h]
fadd st(0), st(3)
fstp dword ptr [esp + 014h]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 018h]
fld dword ptr [ecx + 024h]
fmul dword ptr ds:[unk_858b8c]
fxch st(2)
fmul st(0), st(2)
fstp dword ptr [esp + 020h]
fmul st(0), st(1)
fxch st(1)
fstp st(0)
fld dword ptr [esp + 020h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fadd st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
je near ptr loc_44a164
mov eax, edi
push esi
imul eax, eax, 019Ch
jmp short loc_44a0b5
loc_44a0b1:
mov eax, dword ptr [esp + 014h]
loc_44a0b5:
mov ecx, dword ptr [ebx + 4]
dec edi
sub eax, 019Ch
test byte ptr [edi + ecx*1], 080h
mov dword ptr [esp + 014h], eax
jne near ptr loc_44a15b
mov ecx, dword ptr [ebx]
add ecx, eax
je near ptr loc_44a15b
cmp byte ptr [ecx + 0147h], dl
jne short loc_44a15b
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_44a0ea
add eax, 030h
jmp short loc_44a0ed
loc_44a0ea:
lea eax, [ecx + 4]
loc_44a0ed:
fld dword ptr [esp + 018h]
mov esi, dword ptr [ebp]
test esi, esi
fsub dword ptr [eax]
fld dword ptr [esp + 01Ch]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 034h]
je short loc_44a152
fld dword ptr [esp + 034h]
fcomp st(1)
fnstsw ax
test ah, 5
mov eax, dword ptr [esp + 038h]
jp short loc_44a12e
fstp dword ptr [esp + 010h]
mov dword ptr [eax], esi
jmp short loc_44a154
loc_44a12e:
cmp dword ptr [eax], 0
je short loc_44a142
fld dword ptr [esp + 034h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_44a15b
loc_44a142:
mov eax, dword ptr [esp + 038h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 010h], ecx
jmp short loc_44a15b
loc_44a152:
fstp st(0)
loc_44a154:
fld dword ptr [esp + 034h]
mov dword ptr [ebp], ecx
loc_44a15b:
test edi, edi
jne near ptr loc_44a0b1
pop esi
loc_44a164:
pop edi
fstp st(0)
pop ebp
pop ebx
add esp, 020h
ret 8
db 090h
.text ends
end
