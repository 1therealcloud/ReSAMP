.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_8594fc:byte
extern unk_96a71c:byte
public sub_849b40
.text segment byte public use32 'CODE'
sub_849b40:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_8594fc]
fstp dword ptr ds:[unk_96a71c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
