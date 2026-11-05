.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN14CEntityScanner5ClearEv
public loc_5ff9e0
public loc_5ff9f2
public loc_5ffa0e
.text segment byte public use32 'CODE'
_ZN14CEntityScanner5ClearEv:
push ebx
push esi
mov ebx, ecx
push edi
lea esi, [ebx + 0Ch]
mov edi, 010h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5ff9e0:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5ff9f2
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_5ff9f2:
add esi, 4
dec edi
jne short loc_5ff9e0
mov ecx, dword ptr [ebx + 04Ch]
test ecx, ecx
lea esi, [ebx + 04Ch]
je short loc_5ffa0e
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_5ffa0e:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
