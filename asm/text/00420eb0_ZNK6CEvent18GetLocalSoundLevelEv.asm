.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _ZNK6CEvent18GetLocalSoundLevelEv
.text segment byte public use32 'CODE'
_ZNK6CEvent18GetLocalSoundLevelEv:
fld dword ptr ds:[fZero]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
