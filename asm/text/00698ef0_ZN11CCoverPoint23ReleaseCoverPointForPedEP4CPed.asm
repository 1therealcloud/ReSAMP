.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN11CCoverPoint23ReleaseCoverPointForPedEP4CPed
public loc_698f00
public loc_698f10
public loc_698f16
.text segment byte public use32 'CODE'
_ZN11CCoverPoint23ReleaseCoverPointForPedEP4CPed:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
lea esi, [ecx + 014h]
mov edi, 2
nop
loc_698f00:
mov ecx, dword ptr [esi]
cmp ecx, ebx
jne short loc_698f16
test ecx, ecx
je short loc_698f10
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_698f10:
mov dword ptr [esi], 0
loc_698f16:
add esi, 4
dec edi
jne short loc_698f00
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
