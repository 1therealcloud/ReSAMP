.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAEStreamingChannel9SetBassEQEaf:near
public _ZN16CAEAudioHardware13DisableBassEqEv
.text segment byte public use32 'CODE'
_ZN16CAEAudioHardware13DisableBassEqEv:
mov ecx, dword ptr [ecx + 0E10h]
push 0
push 0
call near ptr _ZN19CAEStreamingChannel9SetBassEQEaf
ret
.text ends
end
