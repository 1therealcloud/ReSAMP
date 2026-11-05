.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_872a70:byte
extern unk_c81348:byte
public sub_855470
.text segment byte public use32 'CODE'
sub_855470:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_872a70]
fstp dword ptr ds:[unk_c81348]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
