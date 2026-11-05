.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85896c:byte
extern unk_8e3fbc:byte
public sub_848ff0
.text segment byte public use32 'CODE'
sub_848ff0:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85896c]
fstp dword ptr ds:[unk_8e3fbc]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
