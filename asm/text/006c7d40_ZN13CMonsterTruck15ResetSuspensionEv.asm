.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile15ResetSuspensionEv:near
public _ZN13CMonsterTruck15ResetSuspensionEv
public loc_6c7d60
.text segment byte public use32 'CODE'
_ZN13CMonsterTruck15ResetSuspensionEv:
push esi
mov esi, ecx
call near ptr _ZN11CAutomobile15ResetSuspensionEv
lea eax, [esi + 0838h]
mov ecx, 4
mov edx, 03F800000h
jmp short loc_6c7d60
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6c7d60:
mov esi, dword ptr [eax + 050h]
mov dword ptr [eax], esi
mov dword ptr [eax + 0150h], edx
add eax, 4
dec ecx
jne short loc_6c7d60
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
