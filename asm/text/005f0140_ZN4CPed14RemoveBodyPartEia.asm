.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CLocalisation10ShootLimbsEv:near
extern _printf:near
extern aTryingToRemove:byte
public _ZN4CPed14RemoveBodyPartEia
public loc_5f0168
public loc_5f0181
.text segment byte public use32 'CODE'
_ZN4CPed14RemoveBodyPartEia:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
mov eax, dword ptr [esi + ebx*4 + 0488h]
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
jne short loc_5f0168
push offset aTryingToRemove
call near ptr _printf
add esp, 4
pop esi
pop ebx
ret 8
loc_5f0168:
call near ptr _ZN13CLocalisation10ShootLimbsEv
test al, al
je short loc_5f0181
or dword ptr [esi + 046Ch], 08000h
mov byte ptr [esi + 0754h], bl
loc_5f0181:
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
