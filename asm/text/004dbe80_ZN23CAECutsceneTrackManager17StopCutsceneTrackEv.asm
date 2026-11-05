.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN23CAECutsceneTrackManager17StopCutsceneTrackEv
public loc_4dbe98
public loc_4dbe9f
.text segment byte public use32 'CODE'
_ZN23CAECutsceneTrackManager17StopCutsceneTrackEv:
mov eax, dword ptr [ecx + 8]
xor edx, edx
cmp eax, edx
je short loc_4dbe98
cmp eax, 1
je short loc_4dbe98
cmp eax, 2
je short loc_4dbe98
cmp eax, 3
jne short loc_4dbe9f
loc_4dbe98:
mov dword ptr [ecx + 8], 4
loc_4dbe9f:
mov byte ptr [ecx], dl
mov byte ptr [ecx + 1], dl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
