.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision14TestLineSphereERK8CColLineRK10CColSphere:near
extern _ZN8CColLineC2ERK7CVectorS2_:near
extern sub_411e70:near
public sub_417f20
public loc_417f68
public loc_417f70
.text segment byte public use32 'CODE'
sub_417f20:
sub esp, 034h
push ebx
mov ebx, dword ptr [esp + 03Ch]
fld dword ptr [ebx]
push esi
mov esi, dword ptr [esp + 048h]
fsub dword ptr [esi]
fld dword ptr [ebx + 4]
fsub dword ptr [esi + 4]
fld dword ptr [ebx + 8]
fsub dword ptr [esi + 8]
fld dword ptr [esi + 0Ch]
fadd dword ptr [ebx + 0Ch]
fld st(3)
fmul st(0), st(4)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
fcompp
fstp st(0)
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_417f70
loc_417f68:
pop esi
mov al, 1
pop ebx
add esp, 034h
ret
loc_417f70:
mov edx, dword ptr [esp + 044h]
push esi
push edx
call near ptr sub_411e70
add esp, 8
test al, al
jne short loc_417f68
push edi
push edx
push ebx
lea ecx, [esp + 028h]
call near ptr _ZN8CColLineC2ERK7CVectorS2_
mov ecx, 5
lea edi, [esp + 0Ch]
rep movsd
fld dword ptr [esp + 018h]
fadd dword ptr [ebx + 0Ch]
fstp dword ptr [esp + 018h]
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr _ZN10CCollision14TestLineSphereERK8CColLineRK10CColSphere
add esp, 8
pop edi
test al, al
pop esi
setne al
pop ebx
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
