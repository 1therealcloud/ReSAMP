.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CMessages13BriefMessagesE:byte
extern unk_c1a998:byte
public _ZN9CMessages13ClearMessagesEh
public loc_69dce0
public loc_69dcf2
public loc_69dd00
public loc_69dd0b
public loc_69dd22
.text segment byte public use32 'CODE'
_ZN9CMessages13ClearMessagesEh:
push ebx
push esi
xor ebx, ebx
xor edx, edx
mov esi, offset unk_c1a998
jmp short loc_69dce0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_69dce0:
cmp byte ptr [esp + 0Ch], bl
je short loc_69dcf2
cmp dx, 1
je short loc_69dd0b
cmp dx, 4
je short loc_69dd0b
loc_69dcf2:
mov eax, esi
mov ecx, 4
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_69dd00:
mov dword ptr [eax - 028h], ebx
mov dword ptr [eax], ebx
add eax, 030h
dec ecx
jne short loc_69dd00
loc_69dd0b:
inc edx
add esi, 0C0h
cmp dx, 7
jl short loc_69dce0
mov eax, offset _ZN9CMessages13BriefMessagesE
mov ecx, 8
loc_69dd22:
mov dword ptr [eax - 028h], ebx
mov dword ptr [eax], ebx
add eax, 030h
dec ecx
jne short loc_69dd22
pop esi
pop ebx
ret
.text ends
end
