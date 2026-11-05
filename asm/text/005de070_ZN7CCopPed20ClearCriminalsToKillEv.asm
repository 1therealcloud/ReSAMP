.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN7CCopPed20ClearCriminalsToKillEv
public loc_5de080
public loc_5de0b3
public loc_5de0b9
.text segment byte public use32 'CODE'
_ZN7CCopPed20ClearCriminalsToKillEv:
push ebp
push esi
lea esi, [ecx + 07ACh]
mov ebp, 5
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5de080:
mov eax, dword ptr [esi]
test eax, eax
je short loc_5de0b9
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + 054Ch], ecx
mov eax, dword ptr [esi]
and dword ptr [eax + 0470h], 0FFFFFFBFh
mov edx, dword ptr [esi]
mov dword ptr [edx + 0790h], 03F800000h
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5de0b3
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5de0b3:
mov dword ptr [esi], 0
loc_5de0b9:
add esi, 4
dec ebp
jne short loc_5de080
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
