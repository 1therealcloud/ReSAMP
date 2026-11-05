.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_86504c:byte
extern unk_ba1770:byte
public sub_84ec00
.text segment byte public use32 'CODE'
sub_84ec00:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_86504c]
fstp dword ptr ds:[unk_ba1770]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
