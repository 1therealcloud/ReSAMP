.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_858c08:byte
extern unk_9655fc:byte
public sub_849370
.text segment byte public use32 'CODE'
sub_849370:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_858c08]
fstp dword ptr ds:[unk_9655fc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
