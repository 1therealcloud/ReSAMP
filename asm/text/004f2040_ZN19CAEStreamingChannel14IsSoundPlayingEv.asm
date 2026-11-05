.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CAEStreamingChannel14IsSoundPlayingEv
public loc_4f205d
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel14IsSoundPlayingEv:
mov eax, dword ptr [ecx + 060074h]
cmp eax, -3
je short loc_4f205d
cmp eax, -4
je short loc_4f205d
cmp eax, -5
je short loc_4f205d
cmp eax, -1
je short loc_4f205d
xor al, al
ret
loc_4f205d:
mov al, 1
ret
.text ends
end
