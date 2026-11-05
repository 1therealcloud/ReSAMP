.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CAEVorbisDecoder13GetSampleRateEv
public loc_50256e
.text segment byte public use32 'CODE'
_ZN16CAEVorbisDecoder13GetSampleRateEv:
mov al, byte ptr [ecx + 01Ch]
test al, al
je short loc_50256e
mov eax, dword ptr [ecx + 024h]
mov eax, dword ptr [eax + 8]
ret
loc_50256e:
or eax, 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
