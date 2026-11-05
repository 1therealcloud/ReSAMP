.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AERadioTrackManager:byte
extern CAECutsceneTrackManager:byte
extern _ZN20CAERadioTrackManager10StartRadioEaafh:near
extern _ZN23CAECutsceneTrackManager22GetCutsceneTrackStatusEv:near
public _ZN12CAudioEngine10StartRadioEaa
public loc_507de6
.text segment byte public use32 'CODE'
_ZN12CAudioEngine10StartRadioEaa:
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager22GetCutsceneTrackStatusEv
test al, al
jne short loc_507de6
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push 0
push 0
push eax
push ecx
mov ecx, offset AERadioTrackManager
call near ptr _ZN20CAERadioTrackManager10StartRadioEaafh
loc_507de6:
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
