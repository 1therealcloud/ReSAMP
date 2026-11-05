.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_870198:byte
extern unk_c18f5c:byte
public sub_852890
.text segment byte public use32 'CODE'
sub_852890:
fld dword ptr ds:[unk_870198]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c18f5c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
