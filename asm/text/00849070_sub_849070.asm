.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_85896c:byte
extern unk_8e3fcc:byte
public sub_849070
.text segment byte public use32 'CODE'
sub_849070:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_85896c]
fstp dword ptr ds:[unk_8e3fcc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
