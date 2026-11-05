.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_858b9c:byte
extern unk_96557c:byte
public sub_8492b0
.text segment byte public use32 'CODE'
sub_8492b0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_858b9c]
fstp dword ptr ds:[unk_96557c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
