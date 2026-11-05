.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK11CAutomobile15IsDoorFullyOpenEj
public loc_6a63fc
public loc_6a640c
public loc_6a641c
public loc_6a642c
public loc_6a643c
public loc_6a643e
public loc_6a6444
public loc_6a645c
.text segment byte public use32 'CODE'
_ZNK11CAutomobile15IsDoorFullyOpenEj:
mov edx, dword ptr [esp + 4]
add edx, -8
xor al, al
cmp edx, 0Ah
db 077h,050h ; ja 0x6a643e
db 0Fh,0B6h,092h ; movzx edx, byte ptr [edx + 0x6a645c]
dd offset loc_6a645c
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x6a6444]
dd offset loc_6a6444
loc_6a63fc:
mov eax, dword ptr [ecx]
mov dword ptr [esp + 4], 2
jmp dword ptr [eax + 088h]
loc_6a640c:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], 3
jmp dword ptr [edx + 088h]
loc_6a641c:
mov eax, dword ptr [ecx]
mov dword ptr [esp + 4], 4
jmp dword ptr [eax + 088h]
loc_6a642c:
mov edx, dword ptr [ecx]
mov dword ptr [esp + 4], 5
jmp dword ptr [edx + 088h]
loc_6a643c:
xor al, al
loc_6a643e:
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6a6444:
dd offset loc_6a640c
dd offset loc_6a642c
dd offset loc_6a63fc
dd offset loc_6a641c
dd offset loc_6a643c
dd offset loc_6a643e
loc_6a645c:
db 00h,01h,02h,03h,05h,05h,05h,05h,05h,05h,04h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
