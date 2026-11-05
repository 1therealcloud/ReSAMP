.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_858c34:byte
extern unk_9689f8:byte
public sub_849430
.text segment byte public use32 'CODE'
sub_849430:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_858c34]
fstp dword ptr ds:[unk_9689f8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
