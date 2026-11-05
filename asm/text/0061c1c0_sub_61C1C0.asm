.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c170d4:byte
public _sub_61C1C0
.text segment byte public use32 'CODE'
_sub_61C1C0:
movsx eax, byte ptr [ecx + 024h]
add eax, -4
xor ecx, ecx
test eax, eax
setl cl
dec ecx
and eax, ecx
imul eax, eax, 088h
fld dword ptr [eax + unk_c170d4]
ret
db 090h,090h
.text ends
end
