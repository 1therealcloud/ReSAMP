.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_866ed8:byte
extern unk_bb4a5c:byte
public sub_84fb80
.text segment byte public use32 'CODE'
sub_84fb80:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_866ed8]
fstp dword ptr ds:[unk_bb4a5c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
