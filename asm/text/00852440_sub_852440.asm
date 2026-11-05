.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858620:byte
extern unk_86f428:byte
extern unk_c18c9c:byte
public sub_852440
.text segment byte public use32 'CODE'
sub_852440:
fld dword ptr ds:[unk_86f428]
fmul dword ptr ds:[unk_858620]
fstp dword ptr ds:[unk_c18c9c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
