.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN7CCopPed10SetPartnerEPS_
public loc_5dde93
public loc_5ddea3
.text segment byte public use32 'CODE'
_ZN7CCopPed10SetPartnerEPS_:
push esi
lea esi, [ecx + 07A8h]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5dde93
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5dde93:
mov ecx, dword ptr [esp + 8]
test ecx, ecx
mov dword ptr [esi], ecx
je short loc_5ddea3
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_5ddea3:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
