.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN8CAESound9StopSoundEv
public loc_4ef1dc
.text segment byte public use32 'CODE'
_ZN8CAESound9StopSoundEv:
push esi
lea esi, [ecx + 8]
mov word ptr [ecx + 068h], 1
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4ef1dc
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4ef1dc:
pop esi
ret
db 090h,090h
.text ends
end
