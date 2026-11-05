.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CAEAudioHardware18StartTrackPlaybackEv
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware18StartTrackPlaybackEv:
mov eax, ecx
mov ecx, dword ptr [eax + 0E10h]
movsx eax, byte ptr [eax + 01010h]
mov edx, dword ptr [ecx]
push 03F800000h
push eax
push 0
call dword ptr [edx + 014h]
ret
db 090h,090h,090h
.text ends
end
