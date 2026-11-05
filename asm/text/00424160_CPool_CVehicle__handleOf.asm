.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CPool_CVehicle__handleOf
.text segment byte public use32 'CODE'
_CPool_CVehicle__handleOf:
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 4]
sub edx, eax
mov eax, 06572EC3h
imul edx
sar edx, 6
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [edx + ecx*1]
shl edx, 8
add eax, edx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
