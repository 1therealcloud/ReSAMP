.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESound18StopSoundAndForgetEv:near
public sub_5034e0
public loc_5034fc
.text segment byte public use32 'CODE'
sub_5034e0:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 09Ch]
test ecx, ecx
je short loc_5034fc
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 09Ch], 0
loc_5034fc:
pop esi
ret
db 090h,090h
.text ends
end
