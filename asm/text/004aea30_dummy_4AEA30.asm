.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
public dummy_4AEA30
.text segment byte public use32 'CODE'
dummy_4AEA30:
fld dword ptr ds:[unk_858628]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
