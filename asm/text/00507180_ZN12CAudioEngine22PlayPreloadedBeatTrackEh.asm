.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CAECutsceneTrackManager:byte
extern _ZN23CAECutsceneTrackManager26PlayPreloadedCutsceneTrackEv:near
public _ZN12CAudioEngine22PlayPreloadedBeatTrackEh
.text segment byte public use32 'CODE'
_ZN12CAudioEngine22PlayPreloadedBeatTrackEh:
push esi
mov esi, ecx
mov ecx, offset CAECutsceneTrackManager
call near ptr _ZN23CAECutsceneTrackManager26PlayPreloadedCutsceneTrackEv
mov al, byte ptr [esp + 8]
mov byte ptr [esi], al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
