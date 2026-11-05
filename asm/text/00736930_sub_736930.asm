.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c88950:byte
public _sub_736930
.text segment byte public use32 'CODE'
_sub_736930:
movzx eax, byte ptr [esp + 4]
imul eax, eax, 07Ch
mov eax, dword ptr [eax + unk_c88950]
ret
db 090h
.text ends
end
