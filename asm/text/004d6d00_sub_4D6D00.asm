.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D6D00
public loc_4d6d0f
public loc_4d6d12
public loc_4d6d15
public loc_4d6d18
public loc_4d6d1b
public loc_4d6d20
.text segment byte public use32 'CODE'
_sub_4D6D00:
mov eax, dword ptr [ecx + 8]
cmp eax, 7
db 077h,013h ; ja 0x4d6d1b
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4d6d20]
dd offset loc_4d6d20
loc_4d6d0f:
mov al, 1
ret
loc_4d6d12:
mov al, 2
ret
loc_4d6d15:
mov al, 3
ret
loc_4d6d18:
mov al, 4
ret
loc_4d6d1b:
xor al, al
ret
mov edi, edi
loc_4d6d20:
dd offset loc_4d6d0f
dd offset loc_4d6d0f
dd offset loc_4d6d12
dd offset loc_4d6d15
dd offset loc_4d6d18
dd offset loc_4d6d18
dd offset loc_4d6d18
dd offset loc_4d6d18
.text ends
end
