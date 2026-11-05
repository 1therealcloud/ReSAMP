.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CSkidmarks11RegisterOneEjRK7CVectorff13eSkidmarkTypePbf:near
public _ZN10CSkidmarks11RegisterOneEjRK7CVectorffPbS3_f
public loc_720ede
public loc_720eec
.text segment byte public use32 'CODE'
_ZN10CSkidmarks11RegisterOneEjRK7CVectorffPbS3_f:
mov ecx, dword ptr [esp + 018h]
mov dl, byte ptr [ecx]
xor eax, eax
test dl, dl
je short loc_720ede
mov eax, 3
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 014h], eax
jmp near ptr _ZN10CSkidmarks11RegisterOneEjRK7CVectorff13eSkidmarkTypePbf
loc_720ede:
mov edx, dword ptr [esp + 014h]
cmp byte ptr [edx], 0
je short loc_720eec
mov eax, 1
loc_720eec:
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 014h], eax
jmp near ptr _ZN10CSkidmarks11RegisterOneEjRK7CVectorff13eSkidmarkTypePbf
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
