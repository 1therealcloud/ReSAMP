.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872eac:byte
extern unk_c8cdd4:byte
public sub_855e60
.text segment byte public use32 'CODE'
sub_855e60:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872eac]
fstp dword ptr ds:[unk_c8cdd4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
