.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_872a6c:byte
extern unk_c8134c:byte
public sub_855490
.text segment byte public use32 'CODE'
sub_855490:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_872a6c]
fstp dword ptr ds:[unk_c8134c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
