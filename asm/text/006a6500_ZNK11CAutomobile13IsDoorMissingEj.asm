.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK11CAutomobile13IsDoorMissingEj
public loc_6a651c
public loc_6a652c
public loc_6a653c
public loc_6a654c
public loc_6a655c
public loc_6a655e
public loc_6a6564
public loc_6a657c
.text segment byte public use32 'CODE'
_ZNK11CAutomobile13IsDoorMissingEj:
mov edx, dword ptr [esp + 4]
add edx, -8
xor al, al
cmp edx, 0Ah
db 077h,050h ; ja 0x6a655e
db 0Fh,0B6h,092h ; movzx edx, byte ptr [edx + 0x6a657c]
dd offset loc_6a657c
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x6a6564]
dd offset loc_6a6564
loc_6a651c:
mov eax, dword ptr [ecx]
mov dword ptr [esp + 4], 2
jmp dword ptr [eax + 098h]
loc_6a652c:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], 3
jmp dword ptr [edx + 098h]
loc_6a653c:
mov eax, dword ptr [ecx]
mov dword ptr [esp + 4], 4
jmp dword ptr [eax + 098h]
loc_6a654c:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], 5
jmp dword ptr [edx + 098h]
loc_6a655c:
mov al, 1
loc_6a655e:
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6a6564:
dd offset loc_6a652c
dd offset loc_6a654c
dd offset loc_6a651c
dd offset loc_6a653c
dd offset loc_6a655c
dd offset loc_6a655e
loc_6a657c:
db 00h,01h,02h,03h,05h,05h,05h,05h,05h,05h,04h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
