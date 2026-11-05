.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CAEVorbisDecoder11GetStreamIDEv
.text segment byte public use32 'CODE'
_ZN16CAEVorbisDecoder11GetStreamIDEv:
mov eax, dword ptr [ecx + 020h]
mov eax, dword ptr [eax + 01Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
