.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_481050
public loc_481063
public loc_481073
.text segment byte public use32 'CODE'
_sub_481050:
push esi
lea esi, [ecx + 071Ch]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_481063
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_481063:
mov ecx, dword ptr [esp + 8]
test ecx, ecx
mov dword ptr [esi], ecx
je short loc_481073
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_481073:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
