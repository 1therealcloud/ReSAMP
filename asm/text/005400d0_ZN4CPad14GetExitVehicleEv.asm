.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad14GetExitVehicleEv
public loc_5400f7
public loc_540100
public loc_540109
public loc_54010c
.text segment byte public use32 'CODE'
_ZN4CPad14GetExitVehicleEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,02Fh ; jne 0x540109
mov al, byte ptr [ecx + 0119h]
test al, al
db 075h,025h ; jne 0x540109
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,019h ; ja 0x540109
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x54010c]
dd offset loc_54010c
loc_5400f7:
cmp word ptr [ecx + 01Eh], 0
setne al
ret
loc_540100:
cmp word ptr [ecx + 8], 0
setne al
ret
loc_540109:
xor al, al
ret
loc_54010c:
dd offset loc_5400f7
dd offset loc_5400f7
dd offset loc_540100
dd offset loc_5400f7
nop
nop
nop
nop
.text ends
end
