.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_866d5c:byte
extern unk_baf63c:byte
public sub_84f5a0
.text segment byte public use32 'CODE'
sub_84f5a0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_866d5c]
fstp dword ptr ds:[unk_baf63c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
