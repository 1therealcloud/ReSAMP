.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CSpecialFX15bSnapShotActiveE:byte
extern _ZN6CTimer13ms_fTimeScaleE:byte
public sub_721d30
public loc_721d4a
.text segment byte public use32 'CODE'
sub_721d30:
mov al, byte ptr ds:[_ZN10CSpecialFX15bSnapShotActiveE]
test al, al
je short loc_721d4a
mov byte ptr ds:[_ZN10CSpecialFX15bSnapShotActiveE], 0
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 03F800000h
loc_721d4a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
