.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CSpecialFX14SnapShotFramesE:byte
extern _ZN10CSpecialFX15bSnapShotActiveE:byte
public _sub_700C60
.text segment byte public use32 'CODE'
_sub_700C60:
mov byte ptr ds:[_ZN10CSpecialFX15bSnapShotActiveE], 1
mov dword ptr ds:[_ZN10CSpecialFX14SnapShotFramesE], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
