.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public dummy_6916E0
public loc_6916f6
.text segment byte public use32 'CODE'
dummy_6916E0:
push esi
lea esi, [ecx + 8]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_6916f6
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_6916f6:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
