.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872a24:byte
extern unk_c80728:byte
public sub_855380
.text segment byte public use32 'CODE'
sub_855380:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872a24]
fstp dword ptr ds:[unk_c80728]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
