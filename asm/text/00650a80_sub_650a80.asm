.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _eh_handler_650a80:near
extern sub_64fc10:near
public sub_650a80
public loc_650b23
public loc_650b26
.text segment byte public use32 'CODE'
sub_650a80:
push -1
push offset _eh_handler_650a80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 06Ch
push esi
mov esi, dword ptr [esp + 084h]
mov eax, dword ptr [esi + 014h]
push edi
mov edi, ecx
push eax
lea ecx, [esp + 030h]
call near ptr _ZN7CMatrixC2ERKS_
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 08Ch]
push eax
push ecx
push esi
lea edx, [esp + 020h]
push edx
mov ecx, edi
mov dword ptr [esp + 08Ch], 0
call near ptr sub_64fc10
mov ecx, dword ptr [eax]
mov dword ptr [esp + 8], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 8]
push ecx
lea edx, [esp + 030h]
mov dword ptr [esp + 014h], eax
push edx
lea eax, [esp + 028h]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esi + 014h]
add esp, 0Ch
test eax, eax
je short loc_650b23
add eax, 030h
jmp short loc_650b26
loc_650b23:
lea eax, [esi + 4]
loc_650b26:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov esi, dword ptr [esp + 084h]
mov dword ptr [esp + 014h], ecx
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 8]
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
mov ecx, esi
fstp dword ptr [esp + 8]
mov edx, dword ptr [esp + 8]
fld dword ptr [esp + 018h]
mov dword ptr [ecx], edx
fadd dword ptr [esp + 0Ch]
mov dword ptr [esp + 07Ch], 0FFFFFFFFh
fstp dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Ch]
fld dword ptr [esp + 01Ch]
mov dword ptr [ecx + 4], eax
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 8], edx
lea ecx, [esp + 02Ch]
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 074h]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 078h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
