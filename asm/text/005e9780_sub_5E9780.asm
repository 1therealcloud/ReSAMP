.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
public _sub_5E9780
.text segment byte public use32 'CODE'
_sub_5E9780:
sub esp, 018h
mov eax, dword ptr [esp + 01Ch]
add eax, 028h
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
mov dword ptr [esp + 4], edx
mov edx, dword ptr [esp + 020h]
push ecx
mov dword ptr [esp + 0Ch], eax
push edx
lea eax, [esp + 014h]
push eax
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
