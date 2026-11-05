.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_87065c:byte
extern unk_c19660:byte
public sub_852bf0
.text segment byte public use32 'CODE'
sub_852bf0:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_87065c]
fstp dword ptr ds:[unk_c19660]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
