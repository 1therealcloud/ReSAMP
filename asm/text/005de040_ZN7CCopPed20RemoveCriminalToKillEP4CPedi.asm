.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN7CCopPed20RemoveCriminalToKillEP4CPedi
public loc_5de05e
.text segment byte public use32 'CODE'
_ZN7CCopPed20RemoveCriminalToKillEP4CPedi:
mov eax, dword ptr [esp + 8]
push esi
lea esi, [ecx + eax*4 + 07ACh]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5de05e
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_5de05e:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
