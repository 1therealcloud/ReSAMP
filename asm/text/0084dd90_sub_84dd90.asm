.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8639ac:byte
extern unk_b71a5c:byte
public sub_84dd90
.text segment byte public use32 'CODE'
sub_84dd90:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8639ac]
fstp dword ptr ds:[unk_b71a5c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
