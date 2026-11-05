.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK11CAutomobile12IsDoorClosedEj
public loc_6a648c
public loc_6a649c
public loc_6a64ac
public loc_6a64bc
public loc_6a64cc
public loc_6a64ce
public loc_6a64d4
public loc_6a64ec
.text segment byte public use32 'CODE'
_ZNK11CAutomobile12IsDoorClosedEj:
mov edx, dword ptr [esp + 4]
add edx, -8
xor al, al
cmp edx, 0Ah
db 077h,050h ; ja 0x6a64ce
db 0Fh,0B6h,092h ; movzx edx, byte ptr [edx + 0x6a64ec]
dd offset loc_6a64ec
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x6a64d4]
dd offset loc_6a64d4
loc_6a648c:
mov eax, dword ptr [ecx]
mov dword ptr [esp + 4], 2
jmp dword ptr [eax + 090h]
loc_6a649c:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], 3
jmp dword ptr [edx + 090h]
loc_6a64ac:
mov eax, dword ptr [ecx]
mov dword ptr [esp + 4], 4
jmp dword ptr [eax + 090h]
loc_6a64bc:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], 5
jmp dword ptr [edx + 090h]
loc_6a64cc:
xor al, al
loc_6a64ce:
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6a64d4:
dd offset loc_6a649c
dd offset loc_6a64bc
dd offset loc_6a648c
dd offset loc_6a64ac
dd offset loc_6a64cc
dd offset loc_6a64ce
loc_6a64ec:
db 00h,01h,02h,03h,05h,05h,05h,05h,05h,05h,04h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
