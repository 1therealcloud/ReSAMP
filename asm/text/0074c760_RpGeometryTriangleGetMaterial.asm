.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpGeometryTriangleGetMaterial
public loc_74c771
.text segment byte public use32 'CODE'
_RpGeometryTriangleGetMaterial:
mov eax, dword ptr [esp + 8]
mov ax, word ptr [eax + 6]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_74c771
xor eax, eax
ret
loc_74c771:
mov ecx, dword ptr [esp + 4]
and eax, 0FFFFh
mov edx, dword ptr [ecx + 020h]
mov eax, dword ptr [edx + eax*4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
