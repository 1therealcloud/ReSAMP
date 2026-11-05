.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_864e94:byte
extern unk_b7cd94:byte
public sub_84e960
.text segment byte public use32 'CODE'
sub_84e960:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_864e94]
fstp dword ptr ds:[unk_b7cd94]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
