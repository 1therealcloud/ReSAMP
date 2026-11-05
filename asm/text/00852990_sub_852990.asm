.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
extern unk_870394:byte
extern unk_c18f88:byte
public sub_852990
.text segment byte public use32 'CODE'
sub_852990:
fld dword ptr ds:[unk_858628]
fdiv dword ptr ds:[unk_870394]
fstp dword ptr ds:[unk_c18f88]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
