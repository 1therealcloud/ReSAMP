.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK16CEventSoundQuiet18GetLocalSoundLevelEv
.text segment byte public use32 'CODE'
_ZNK16CEventSoundQuiet18GetLocalSoundLevelEv:
fld dword ptr [ecx + 018h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
