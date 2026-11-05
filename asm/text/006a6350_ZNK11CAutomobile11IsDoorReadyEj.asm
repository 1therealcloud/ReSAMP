.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK11CAutomobile11IsDoorReadyEj
public loc_6a636c
public loc_6a637c
public loc_6a638c
public loc_6a639c
public loc_6a63ac
public loc_6a63ae
public loc_6a63b4
public loc_6a63cc
.text segment byte public use32 'CODE'
_ZNK11CAutomobile11IsDoorReadyEj:
mov edx, dword ptr [esp + 4]
add edx, -8
xor al, al
cmp edx, 0Ah
db 077h,050h ; ja 0x6a63ae
db 0Fh,0B6h,092h ; movzx edx, byte ptr [edx + 0x6a63cc]
dd offset loc_6a63cc
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x6a63b4]
dd offset loc_6a63b4
loc_6a636c:
mov eax, dword ptr [ecx]
mov dword ptr [esp + 4], 2
jmp dword ptr [eax + 080h]
loc_6a637c:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], 3
jmp dword ptr [edx + 080h]
loc_6a638c:
mov eax, dword ptr [ecx]
mov dword ptr [esp + 4], 4
jmp dword ptr [eax + 080h]
loc_6a639c:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], 5
jmp dword ptr [edx + 080h]
loc_6a63ac:
mov al, 1
loc_6a63ae:
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6a63b4:
dd offset loc_6a637c
dd offset loc_6a639c
dd offset loc_6a636c
dd offset loc_6a638c
dd offset loc_6a63ac
dd offset loc_6a63ae
loc_6a63cc:
db 00h,01h,02h,03h,05h,05h,05h,05h,05h,05h,04h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
