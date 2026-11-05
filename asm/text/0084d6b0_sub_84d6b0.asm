.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_862f0c:byte
extern unk_b6ec9c:byte
public sub_84d6b0
.text segment byte public use32 'CODE'
sub_84d6b0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_862f0c]
fstp dword ptr ds:[unk_b6ec9c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
