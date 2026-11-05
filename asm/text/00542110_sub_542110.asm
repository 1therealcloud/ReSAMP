.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_542110
public loc_542136
.text segment byte public use32 'CODE'
_sub_542110:
push esi
lea esi, [ecx + 0DCh]
mov word ptr [ecx + 0F8h], 0
mov dword ptr [ecx + 0D8h], 0
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_542136
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_542136:
mov dword ptr [esi], 0
pop esi
ret
db 090h,090h
.text ends
end
