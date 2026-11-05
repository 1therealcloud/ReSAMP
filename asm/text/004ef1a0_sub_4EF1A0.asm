.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_4EF1A0
public loc_4ef1b6
.text segment byte public use32 'CODE'
_sub_4EF1A0:
push esi
lea esi, [ecx + 8]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4ef1b6
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4ef1b6:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
