.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CAEAudioChannel15IsBufferPlayingEv
.text segment byte public use32 'CODE'
_ZN15CAEAudioChannel15IsBufferPlayingEv:
mov eax, dword ptr [ecx + 05Ch]
and eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
