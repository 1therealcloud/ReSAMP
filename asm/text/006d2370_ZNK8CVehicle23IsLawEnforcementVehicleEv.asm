.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK8CVehicle23IsLawEnforcementVehicleEv
public loc_6d238e
public loc_6d2391
public loc_6d2394
public loc_6d239c
.text segment byte public use32 'CODE'
_ZNK8CVehicle23IsLawEnforcementVehicleEv:
movsx eax, word ptr [ecx + 022h]
add eax, 0FFFFFE55h
cmp eax, 0AEh
db 077h,011h ; ja 0x6d2391
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d239c]
dd offset loc_6d239c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d2394]
dd offset loc_6d2394
loc_6d238e:
mov al, 1
ret
loc_6d2391:
xor al, al
ret
loc_6d2394:
dd offset loc_6d238e
dd offset loc_6d2391
loc_6d239c:
db 00h,01h,01h,00h,01h,00h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,00h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 00h,01h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h,01h
db 01h,01h,01h,01h,01h,01h,01h,01h,01h,00h,00h,00h,00h,01h,00h,090h
db 090h,090h,090h,090h
.text ends
end
