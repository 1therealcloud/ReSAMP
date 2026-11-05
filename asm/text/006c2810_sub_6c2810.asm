.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
public sub_6c2810
public loc_6c2897
public loc_6c28b2
.text segment byte public use32 'CODE'
sub_6c2810:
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
mov edx, dword ptr [esi + 8]
push 0
push 1
fstp dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 020h]
fld dword ptr [esp + 024h]
add edi, 8
fadd dword ptr [esi + 4]
push edi
push edx
fstp dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 02Ch]
push eax
push ecx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
fld dword ptr [esp + 038h]
mov edx, dword ptr [esp + 040h]
fadd dword ptr [edx + 8]
add esp, 024h
fsubr dword ptr [edi]
fst dword ptr [edi]
fcom dword ptr [esi + 078h]
fnstsw ax
test ah, 041h
jne short loc_6c2897
mov eax, dword ptr [esi + 078h]
fstp st(0)
mov dword ptr [edi], eax
pop edi
pop esi
mov dword ptr [ebx], 2
pop ebx
add esp, 0Ch
ret 0Ch
loc_6c2897:
fcomp dword ptr [esi + 084h]
fnstsw ax
test ah, 5
jp short loc_6c28b2
mov ecx, dword ptr [esi + 084h]
mov dword ptr [edi], ecx
mov dword ptr [ebx], 0
loc_6c28b2:
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
