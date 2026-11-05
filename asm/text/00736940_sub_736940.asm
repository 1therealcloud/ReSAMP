.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c88954:byte
public _sub_736940
.text segment byte public use32 'CODE'
_sub_736940:
movzx eax, byte ptr [esp + 4]
imul eax, eax, 07Ch
add eax, offset unk_c88954
ret
db 090h,090h
.text ends
end
