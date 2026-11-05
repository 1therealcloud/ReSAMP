.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts23SuppressedVehicleModelsE:byte
public _ZN11CTheScripts25HasCarModelBeenSuppressedEi
public loc_46a820
public loc_46a835
.text segment byte public use32 'CODE'
_ZN11CTheScripts25HasCarModelBeenSuppressedEi:
mov ecx, dword ptr [esp + 4]
xor al, al
jmp short loc_46a820
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_46a820:
movzx edx, al
cmp dword ptr [edx*4 + _ZN11CTheScripts23SuppressedVehicleModelsE], ecx
je short loc_46a835
inc al
cmp al, 028h
jb short loc_46a820
xor al, al
ret
loc_46a835:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
