.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CAEWaveDecoder13GetSampleRateEv
public loc_50330b
.text segment byte public use32 'CODE'
_ZN14CAEWaveDecoder13GetSampleRateEv:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_50330b
mov eax, dword ptr [ecx + 028h]
ret
loc_50330b:
or eax, 0FFFFFFFFh
ret
db 090h
.text ends
end
