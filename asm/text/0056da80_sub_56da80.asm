.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public sub_56da80
public loc_56da93
public loc_56daa3
.text segment byte public use32 'CODE'
sub_56da80:
push esi
lea esi, [ecx + 0D8h]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_56da93
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_56da93:
mov ecx, dword ptr [esp + 8]
test ecx, ecx
mov dword ptr [esi], ecx
je short loc_56daa3
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_56daa3:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
