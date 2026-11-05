.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CVehicle15GetPlaneNumGunsEv
public loc_6d3f4e
public loc_6d3f54
public loc_6d3f5a
public loc_6d3f60
public loc_6d3f64
public loc_6d3f74
.text segment byte public use32 'CODE'
_ZN8CVehicle15GetPlaneNumGunsEv:
movsx eax, word ptr [ecx + 022h]
add eax, 0FFFFFE57h
cmp eax, 097h
db 077h,020h ; ja 0x6d3f60
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d3f74]
dd offset loc_6d3f74
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d3f64]
dd offset loc_6d3f64
loc_6d3f4e:
mov eax, 1
ret
loc_6d3f54:
mov eax, 6
ret
loc_6d3f5a:
mov eax, 2
ret
loc_6d3f60:
xor eax, eax
ret
nop
loc_6d3f64:
dd offset loc_6d3f4e
dd offset loc_6d3f54
dd offset loc_6d3f5a
dd offset loc_6d3f60
loc_6d3f74:
db 00h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,00h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,00h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,01h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,00h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,00h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,02h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,00h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,02h,090h,090h,090h,090h
.text ends
end
