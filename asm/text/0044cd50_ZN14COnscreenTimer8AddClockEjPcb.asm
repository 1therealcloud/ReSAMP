.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strncpy:near
public _ZN14COnscreenTimer8AddClockEjPcb
public loc_44cd54
public loc_44cd66
public loc_44cd8d
.text segment byte public use32 'CODE'
_ZN14COnscreenTimer8AddClockEjPcb:
mov eax, ecx
xor edx, edx
loc_44cd54:
cmp dword ptr [eax], 0
je short loc_44cd66
inc edx
add eax, 040h
cmp dx, 1
jb short loc_44cd54
ret 0Ch
loc_44cd66:
mov ecx, dword ptr [esp + 4]
mov dl, byte ptr [esp + 0Ch]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 8]
test ecx, ecx
mov byte ptr [eax + 039h], dl
je short loc_44cd8d
push 0Ah
push ecx
add eax, 4
push eax
call near ptr strncpy
add esp, 0Ch
ret 0Ch
loc_44cd8d:
mov byte ptr [eax + 4], 0
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
