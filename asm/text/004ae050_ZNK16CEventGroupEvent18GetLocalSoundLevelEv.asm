.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858628:byte
public _ZNK16CEventGroupEvent18GetLocalSoundLevelEv
.text segment byte public use32 'CODE'
_ZNK16CEventGroupEvent18GetLocalSoundLevelEv:
fld dword ptr ds:[unk_858628]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
