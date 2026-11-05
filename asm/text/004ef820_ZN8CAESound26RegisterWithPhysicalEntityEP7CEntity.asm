.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity
public loc_4ef836
public loc_4ef846
.text segment byte public use32 'CODE'
_ZN8CAESound26RegisterWithPhysicalEntityEP7CEntity:
push esi
lea esi, [ecx + 8]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4ef836
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4ef836:
mov ecx, dword ptr [esp + 8]
test ecx, ecx
je short loc_4ef846
push esi
mov dword ptr [esi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4ef846:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
