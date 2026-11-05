.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
public sub_6c28c0
public loc_6c294a
public loc_6c2965
.text segment byte public use32 'CODE'
sub_6c28c0:
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 01Ch]
push esi
push edi
mov edi, dword ptr [esp + 020h]
mov esi, ecx
push edi
lea eax, [esi + 0Ch]
push eax
lea ecx, [esp + 014h]
push ecx
mov dword ptr [ebx], 1
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [esp + 018h]
fadd dword ptr [esi]
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esi + 8]
push edx
fstp dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 01Ch]
fld dword ptr [esp + 020h]
push 1
fadd dword ptr [esi + 4]
add edi, 8
push edi
push eax
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
push ecx
push edx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
fld dword ptr [esp + 038h]
mov eax, dword ptr [esp + 040h]
fadd dword ptr [eax + 8]
add esp, 024h
fsubr dword ptr [edi]
fst dword ptr [edi]
fcom dword ptr [esi + 078h]
fnstsw ax
test ah, 041h
jne short loc_6c294a
mov ecx, dword ptr [esi + 078h]
fstp st(0)
mov dword ptr [edi], ecx
pop edi
pop esi
mov dword ptr [ebx], 2
pop ebx
add esp, 0Ch
ret 010h
loc_6c294a:
fcomp dword ptr [esi + 084h]
fnstsw ax
test ah, 5
jp short loc_6c2965
mov edx, dword ptr [esi + 084h]
mov dword ptr [edi], edx
mov dword ptr [ebx], 0
loc_6c2965:
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 010h
db 090h,090h
.text ends
end
