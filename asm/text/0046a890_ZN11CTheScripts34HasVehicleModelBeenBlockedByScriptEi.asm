.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts28VehicleModelsBlockedByScriptE:byte
public _ZN11CTheScripts34HasVehicleModelBeenBlockedByScriptEi
public loc_46a8a0
public loc_46a8b5
.text segment byte public use32 'CODE'
_ZN11CTheScripts34HasVehicleModelBeenBlockedByScriptEi:
mov ecx, dword ptr [esp + 4]
xor al, al
jmp short loc_46a8a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_46a8a0:
movzx edx, al
cmp dword ptr [edx*4 + _ZN11CTheScripts28VehicleModelsBlockedByScriptE], ecx
je short loc_46a8b5
inc al
cmp al, 014h
jb short loc_46a8a0
xor al, al
ret
loc_46a8b5:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
