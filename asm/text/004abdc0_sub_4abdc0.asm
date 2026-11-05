.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c17154:byte
public sub_4abdc0
.text segment byte public use32 'CODE'
sub_4abdc0:
movsx eax, byte ptr [ecx + 024h]
mov cl, byte ptr [ecx + 025h]
add eax, -4
xor edx, edx
test eax, eax
setl dl
dec edx
and eax, edx
imul eax, eax, 088h
movzx eax, word ptr [eax + unk_c17154]
mov edx, 010h
shl edx, cl
db 085h,0D0h ; test eax, edx
setne al
ret
db 090h,090h
.text ends
end
