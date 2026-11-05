.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ReleaseVideoPlayer:near
extern mediaControl:byte
public _sub_7467B0
public loc_7467bf
.text segment byte public use32 'CODE'
_sub_7467B0:
mov eax, dword ptr ds:[mediaControl]
test eax, eax
je short loc_7467bf
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 024h]
loc_7467bf:
jmp near ptr _ReleaseVideoPlayer
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
