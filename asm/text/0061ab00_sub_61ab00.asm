.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _ZN7CEntity13UpdateRpHAnimEv:near
public sub_61ab00
public loc_61ab2a
public loc_61ab2d
.text segment byte public use32 'CODE'
sub_61ab00:
sub esp, 0Ch
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, ecx
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRpHAnimEv
mov edx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 014h]
or edx, 0800000h
test eax, eax
mov dword ptr [esi + 01Ch], edx
je short loc_61ab2a
lea esi, [eax + 030h]
jmp short loc_61ab2d
loc_61ab2a:
add esi, 4
loc_61ab2d:
lea ecx, [edi + 050h]
push ecx
push eax
lea edx, [esp + 010h]
push edx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
fld dword ptr [eax]
fadd dword ptr [esi]
add esp, 0Ch
fstp dword ptr [esi]
fld dword ptr [eax + 4]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fld dword ptr [eax + 8]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
mov al, byte ptr [edi + 0Ch]
and al, 0BFh
mov byte ptr [edi + 0Ch], al
pop edi
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
