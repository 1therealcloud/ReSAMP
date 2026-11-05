.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CGarage19IsPointInsideGarageE7CVectorf:near
extern _ZN8CGarages10NumGaragesE:byte
extern _ZN8CGarages8aGaragesE:byte
extern fZero:byte
extern unk_858b8c:byte
public CGarages__FindGarageForThisDoor
public loc_44a272
public loc_44a27c
public loc_44a34f
public loc_44a390
public loc_44a392
public loc_44a3aa
.text segment byte public use32 'CODE'
CGarages__FindGarageForThisDoor:
sub esp, 030h
mov ecx, dword ptr ds:[_ZN8CGarages10NumGaragesE]
push ebx
push ebp
push esi
or eax, 0FFFFFFFFh
xor esi, esi
test ecx, ecx
push edi
mov dword ptr [esp + 014h], 047C34FF3h
mov dword ptr [esp + 018h], eax
jbe near ptr loc_44a3aa
mov edi, dword ptr [esp + 044h]
mov edx, dword ptr [edi + 014h]
mov ecx, offset _ZN8CGarages8aGaragesE
loc_44a272:
test edx, edx
lea eax, [edx + 030h]
jne short loc_44a27c
lea eax, [edi + 4]
loc_44a27c:
mov ebp, dword ptr [eax]
push 040E00000h
sub esp, 0Ch
mov ebx, esp
mov dword ptr [ebx], ebp
mov ebp, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ebx + 4], ebp
mov dword ptr [ebx + 8], eax
call near ptr _ZN7CGarage19IsPointInsideGarageE7CVectorf
test al, al
je near ptr loc_44a392
test edx, edx
fld dword ptr [ecx]
fld dword ptr [ecx + 4]
lea eax, [edx + 030h]
fld dword ptr [ecx + 8]
fstp dword ptr [esp + 024h]
fld dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 010h]
fld dword ptr [ecx + 020h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[fZero]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fadd st(0), st(3)
fstp dword ptr [esp + 01Ch]
fadd st(0), st(1)
fstp st(2)
fstp st(0)
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 024h]
fld dword ptr [ecx + 014h]
fld dword ptr [ecx + 018h]
fld dword ptr [ecx + 024h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 034h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 010h]
fmul dword ptr ds:[fZero]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fadd st(0), st(2)
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 03Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
fstp st(0)
jne short loc_44a34f
lea eax, [edi + 4]
loc_44a34f:
fld dword ptr [eax]
fsub dword ptr [esp + 01Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 020h]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 024h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_44a390
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 018h], esi
jmp short loc_44a392
loc_44a390:
fstp st(0)
loc_44a392:
mov eax, dword ptr ds:[_ZN8CGarages10NumGaragesE]
inc esi
add ecx, 0D8h
cmp esi, eax
jb near ptr loc_44a272
mov eax, dword ptr [esp + 018h]
loc_44a3aa:
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
