.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c88979:byte
public _sub_736910
.text segment byte public use32 'CODE'
_sub_736910:
movzx eax, byte ptr [esp + 4]
imul eax, eax, 07Ch
mov byte ptr [eax + unk_c88979], 0
ret
.text ends
end
