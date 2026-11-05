.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_86fc6c:byte
extern unk_c18d38:byte
public sub_8527c0
.text segment byte public use32 'CODE'
sub_8527c0:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_86fc6c]
fstp dword ptr ds:[unk_c18d38]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
