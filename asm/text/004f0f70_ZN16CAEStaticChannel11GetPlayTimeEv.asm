.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioChannel20ConvertFromBytesToMSEj:near
extern _ZN15CAEAudioChannel26GetCurrentPlaybackPositionEv:near
public _ZN16CAEStaticChannel11GetPlayTimeEv
public loc_4f0f81
.text segment byte public use32 'CODE'
_ZN16CAEStaticChannel11GetPlayTimeEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
call dword ptr [eax + 8]
test al, al
jne short loc_4f0f81
or eax, 0FFFFFFFFh
pop esi
ret
loc_4f0f81:
mov ecx, esi
call near ptr _ZN15CAEAudioChannel26GetCurrentPlaybackPositionEv
push eax
mov ecx, esi
call near ptr _ZN15CAEAudioChannel20ConvertFromBytesToMSEj
movsx eax, ax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
