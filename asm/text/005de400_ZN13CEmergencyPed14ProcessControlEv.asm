.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed14IsPedInControlEv:near
extern _ZN4CPed14ProcessControlEv:near
extern _ZN7CWeapon6UpdateEP4CPed:near
public _ZN13CEmergencyPed14ProcessControlEv
public loc_5de46a
.text segment byte public use32 'CODE'
_ZN13CEmergencyPed14ProcessControlEv:
push esi
mov esi, ecx
call near ptr _ZN4CPed14ProcessControlEv
mov eax, dword ptr [esi + 01Ch]
shr eax, 6
test al, 1
jne short loc_5de46a
cmp dword ptr [esi + 0530h], 037h
je short loc_5de46a
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
push 0
lea ecx, [ecx + esi*1 + 05A0h]
call near ptr _ZN7CWeapon6UpdateEP4CPed
cmp dword ptr [esi + 0530h], 036h
je short loc_5de46a
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
push 0
lea ecx, [edx + esi*1 + 05A0h]
call near ptr _ZN7CWeapon6UpdateEP4CPed
mov eax, dword ptr [esi + 0598h]
sub eax, 012h
je short loc_5de46a
dec eax
jne short loc_5de46a
mov ecx, esi
pop esi
jmp near ptr _ZN4CPed14IsPedInControlEv
loc_5de46a:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
