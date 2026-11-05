.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESound18StopSoundAndForgetEv:near
public _ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv
public loc_4f297b
public loc_4f2990
.text segment byte public use32 'CODE'
_ZN22CAETwinLoopSoundEntity18StopSoundAndForgetEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0A0h]
push edi
xor edi, edi
cmp ecx, edi
je short loc_4f297b
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 0A0h], edi
loc_4f297b:
mov ecx, dword ptr [esi + 0A4h]
cmp ecx, edi
je short loc_4f2990
call near ptr _ZN8CAESound18StopSoundAndForgetEv
mov dword ptr [esi + 0A4h], edi
loc_4f2990:
mov word ptr [esi + 088h], di
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
