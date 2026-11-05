.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CHudColours12GetIntColourEh
.text segment byte public use32 'CODE'
_ZN11CHudColours12GetIntColourEh:
movzx eax, byte ptr [esp + 4]
lea ecx, [ecx + eax*4]
movzx eax, byte ptr [ecx + 1]
xor edx, edx
mov dh, byte ptr [ecx + 2]
movzx ecx, byte ptr [ecx]
shl eax, 010h
or eax, 0FFh
shl ecx, 018h
or edx, 0FFh
add eax, edx
or ecx, 0FFh
add eax, ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
