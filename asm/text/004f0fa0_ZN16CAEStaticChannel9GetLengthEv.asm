.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioChannel20ConvertFromBytesToMSEj:near
public _ZN16CAEStaticChannel9GetLengthEv
.text segment byte public use32 'CODE'
_ZN16CAEStaticChannel9GetLengthEv:
mov eax, dword ptr [ecx + 02Ch]
push eax
call near ptr _ZN15CAEAudioChannel20ConvertFromBytesToMSEj
movsx eax, ax
ret
db 090h,090h,090h
.text ends
end
