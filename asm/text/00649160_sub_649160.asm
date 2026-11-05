.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public sub_649160
public loc_649180
public loc_6491cd
public loc_6491d0
.text segment byte public use32 'CODE'
sub_649160:
sub esp, 018h
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 018h]
movsx eax, word ptr [ecx + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp dword ptr [eax + 03Ch], 5
mov eax, dword ptr [eax + 05Ch]
je short loc_649180
add eax, 030h
loc_649180:
mov edx, dword ptr [eax]
mov dword ptr [esp + 4], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 8], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [ecx + 014h]
lea ecx, [esp + 4]
push ecx
push eax
lea edx, [esp + 018h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax + 014h]
add esp, 0Ch
test ecx, ecx
je short loc_6491cd
lea eax, [ecx + 030h]
jmp short loc_6491d0
loc_6491cd:
add eax, 4
loc_6491d0:
fld dword ptr [esp + 4]
add esi, 0Ch
fadd dword ptr [eax]
fstp dword ptr [esp + 4]
mov ecx, dword ptr [esp + 4]
fld dword ptr [esp + 8]
fadd dword ptr [eax + 4]
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
fld dword ptr [esp + 0Ch]
fadd dword ptr [eax + 8]
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], edx
fstp dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi + 8], eax
pop esi
add esp, 018h
ret
db 090h,090h,090h,090h
.text ends
end
