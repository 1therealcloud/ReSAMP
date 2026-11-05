.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AERadioTrackManager:byte
extern _ZN20CAERadioTrackManager14SetBassSettingEaf:near
public _ZN12CAudioEngine19SetRadioBassSettingEa
.text segment byte public use32 'CODE'
_ZN12CAudioEngine19SetRadioBassSettingEa:
mov eax, dword ptr [esp + 4]
push 03F800000h
push eax
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager14SetBassSettingEaf
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
