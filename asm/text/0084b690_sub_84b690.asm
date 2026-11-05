.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_85aa00:byte
extern unk_a9af40:byte
public sub_84b690
.text segment byte public use32 'CODE'
sub_84b690:
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_85aa00]
fstp dword ptr ds:[unk_a9af40]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
