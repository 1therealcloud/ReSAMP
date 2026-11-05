.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CAEStreamingChannel17GetPlayingTrackIDEv
public loc_4f1a86
public loc_4f1a8b
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel17GetPlayingTrackIDEv:
mov eax, ecx
mov ecx, dword ptr [eax + 06006Ch]
test ecx, ecx
je short loc_4f1a8b
mov eax, dword ptr [eax + 060074h]
cmp eax, -3
je short loc_4f1a86
cmp eax, -4
je short loc_4f1a86
cmp eax, -1
je short loc_4f1a86
cmp eax, -5
jne short loc_4f1a8b
loc_4f1a86:
mov eax, dword ptr [ecx]
jmp dword ptr [eax + 01Ch]
loc_4f1a8b:
or eax, 0FFFFFFFFh
ret
db 090h
.text ends
end
