.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85981c:byte
extern unk_96a8d0:byte
public sub_849cc0
.text segment byte public use32 'CODE'
sub_849cc0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85981c]
fstp dword ptr ds:[unk_96a8d0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
