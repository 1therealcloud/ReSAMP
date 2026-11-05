.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAEAmbienceTrackManager17StopAmbienceTrackEv
public loc_4d6cd8
public loc_4d6cdf
.text segment byte public use32 'CODE'
_ZN23CAEAmbienceTrackManager17StopAmbienceTrackEv:
mov eax, dword ptr [ecx + 8]
xor edx, edx
cmp eax, edx
je short loc_4d6cd8
cmp eax, 1
je short loc_4d6cd8
cmp eax, 2
je short loc_4d6cd8
cmp eax, 3
jne short loc_4d6cdf
loc_4d6cd8:
mov dword ptr [ecx + 8], 4
loc_4d6cdf:
mov byte ptr [ecx], dl
mov byte ptr [ecx + 1], dl
mov byte ptr [ecx + 2], dl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
