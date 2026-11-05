.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b34:byte
public dummy_5FF7E0
.text segment byte public use32 'CODE'
dummy_5FF7E0:
fld dword ptr ds:[unk_858b34]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
