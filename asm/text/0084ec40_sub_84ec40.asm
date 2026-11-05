.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86504c:byte
extern unk_ba1778:byte
public sub_84ec40
.text segment byte public use32 'CODE'
sub_84ec40:
fld dword ptr ds:[unk_86504c]
fmul dword ptr ds:[unk_86504c]
fdivr dword ptr ds:[fOne]
fstp dword ptr ds:[unk_ba1778]
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
