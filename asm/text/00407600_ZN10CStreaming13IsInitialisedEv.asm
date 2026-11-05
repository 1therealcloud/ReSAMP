.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming17ms_bIsInitialisedE:byte
public _ZN10CStreaming13IsInitialisedEv
.text segment byte public use32 'CODE'
_ZN10CStreaming13IsInitialisedEv:
mov eax, dword ptr ds:[_ZN10CStreaming17ms_bIsInitialisedE]
test eax, eax
setne al
ret
db 090h,090h,090h,090h,090h
.text ends
end
