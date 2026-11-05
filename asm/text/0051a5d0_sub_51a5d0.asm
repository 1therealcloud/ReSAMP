.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern sub_41b000:near
public sub_51a5d0
public loc_51a60c
public loc_51a6c4
.text segment byte public use32 'CODE'
sub_51a5d0:
sub esp, 028h
push esi
mov esi, dword ptr [esp + 034h]
push edi
mov edi, dword ptr [esp + 034h]
fld dword ptr [edi]
fcomp dword ptr [esi]
fnstsw ax
test ah, 044h
jp short loc_51a60c
fld dword ptr [edi + 4]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 044h
jp short loc_51a60c
fld dword ptr [edi + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 044h
jp short loc_51a60c
pop edi
xor al, al
pop esi
add esp, 028h
ret 018h
loc_51a60c:
push ebx
mov ebx, dword ptr [esp + 044h]
push 0FFh
push 0
push 0
push esi
push ebx
lea ecx, [esp + 020h]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
push 0FFh
push 0
push 0
push edi
push ebx
lea ecx, [esp + 034h]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov eax, dword ptr [esp + 048h]
mov ebx, dword ptr [esp + 04Ch]
push eax
push ebx
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 018h]
push edx
call near ptr sub_41b000
mov edx, dword ptr [esp + 050h]
add esp, 010h
test al, al
je short loc_51a6c4
fld dword ptr [edi]
mov ecx, dword ptr [ebx]
fsub dword ptr [esi]
mov dword ptr [esp + 038h], ecx
fld dword ptr [edi + 4]
pop ebx
fsub dword ptr [esi + 4]
fld dword ptr [edi + 8]
pop edi
fsub dword ptr [esi + 8]
fstp dword ptr [esp + 0Ch]
fxch st(1)
fmul dword ptr [esp + 030h]
fstp dword ptr [esp + 018h]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 030h]
fld dword ptr [esp + 018h]
fadd dword ptr [esi]
fstp dword ptr [esp + 4]
mov ecx, dword ptr [esp + 4]
fxch st(1)
fadd dword ptr [esi + 4]
fstp dword ptr [esp + 8]
fadd dword ptr [esi + 8]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [edx + 4], ecx
fstp dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [edx + 8], ecx
pop esi
add esp, 028h
ret 018h
loc_51a6c4:
mov ecx, dword ptr [edi]
mov dword ptr [edx], ecx
mov ecx, dword ptr [edi + 4]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [edi + 8]
mov dword ptr [edx + 8], ecx
mov dword ptr [ebx], 03F800000h
pop ebx
pop edi
pop esi
add esp, 028h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
