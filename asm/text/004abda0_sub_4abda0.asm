.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern meleeData:byte
public sub_4abda0
.text segment byte public use32 'CODE'
sub_4abda0:
movsx eax, byte ptr [ecx + 024h]
add eax, -4
xor ecx, ecx
test eax, eax
setl cl
dec ecx
and eax, ecx
imul eax, eax, 088h
mov eax, dword ptr [eax + meleeData]
ret
db 090h,090h
.text ends
end
