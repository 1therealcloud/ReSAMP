.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858630:byte
extern unk_868a58:byte
extern unk_bc4070:byte
public sub_850100
.text segment byte public use32 'CODE'
sub_850100:
fld dword ptr ds:[unk_858630]
fdiv dword ptr ds:[unk_868a58]
fstp dword ptr ds:[unk_bc4070]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
