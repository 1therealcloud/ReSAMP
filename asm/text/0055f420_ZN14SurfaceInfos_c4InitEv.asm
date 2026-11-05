.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14SurfaceInfos_c16LoadSurfaceInfosEv:near
extern _ZN14SurfaceInfos_c18LoadAdhesiveLimitsEv:near
extern _ZN14SurfaceInfos_c21LoadSurfaceAudioInfosEv:near
public _ZN14SurfaceInfos_c4InitEv
.text segment byte public use32 'CODE'
_ZN14SurfaceInfos_c4InitEv:
push esi
mov esi, ecx
call near ptr _ZN14SurfaceInfos_c18LoadAdhesiveLimitsEv
mov ecx, esi
call near ptr _ZN14SurfaceInfos_c16LoadSurfaceInfosEv
mov ecx, esi
pop esi
jmp near ptr _ZN14SurfaceInfos_c21LoadSurfaceAudioInfosEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
