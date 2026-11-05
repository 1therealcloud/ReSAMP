.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPad__LeftShockJustDown:near
extern CPad__LeftShoulder1JustDown:near
extern CPad__RightShoulder1JustDown:near
public _ZN4CPad12HornJustDownEv
public loc_53ff4d
public loc_53ff52
public loc_53ff57
public loc_53ff5c
public loc_53ff60
.text segment byte public use32 'CODE'
_ZN4CPad12HornJustDownEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,022h ; jne 0x53ff5c
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,016h ; ja 0x53ff5c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x53ff60]
dd offset loc_53ff60
loc_53ff4d:
jmp near ptr CPad__LeftShockJustDown
loc_53ff52:
jmp near ptr CPad__LeftShoulder1JustDown
loc_53ff57:
jmp near ptr CPad__RightShoulder1JustDown
loc_53ff5c:
xor al, al
ret
nop
loc_53ff60:
dd offset loc_53ff4d
dd offset loc_53ff52
dd offset loc_53ff57
dd offset loc_53ff4d
.text ends
end
