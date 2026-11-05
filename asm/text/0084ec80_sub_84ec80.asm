.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_86504c:byte
extern unk_ba1780:byte
public sub_84ec80
.text segment byte public use32 'CODE'
sub_84ec80:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_86504c]
fstp dword ptr ds:[unk_ba1780]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
