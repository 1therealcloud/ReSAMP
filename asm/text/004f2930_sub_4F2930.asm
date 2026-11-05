.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESound9StopSoundEv:near
public _sub_4F2930
public loc_4f2942
public loc_4f2952
.text segment byte public use32 'CODE'
_sub_4F2930:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0A0h]
test ecx, ecx
je short loc_4f2942
call near ptr _ZN8CAESound9StopSoundEv
loc_4f2942:
mov ecx, dword ptr [esi + 0A4h]
test ecx, ecx
pop esi
je short loc_4f2952
jmp near ptr _ZN8CAESound9StopSoundEv
loc_4f2952:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
