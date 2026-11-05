.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPad__LeftShoulder1JustDown:near
public _ZN4CPad19ExitVehicleJustDownEv
public loc_540147
public loc_54015b
public loc_54015e
public loc_540163
public loc_540168
.text segment byte public use32 'CODE'
_ZN4CPad19ExitVehicleJustDownEv:
cmp word ptr [ecx + 010Eh], 0
db 075h,039h ; jne 0x540163
mov al, byte ptr [ecx + 0119h]
test al, al
db 075h,02Fh ; jne 0x540163
movzx eax, word ptr [ecx + 010Ah]
cmp eax, 3
db 077h,023h ; ja 0x540163
db 0FFh,024h,085h,068h,01h,054h,00h ; jmp dword ptr [eax*4 + 0x540168]
loc_540147:
cmp word ptr [ecx + 01Eh], 0
je short loc_54015b
cmp word ptr [ecx + 04Eh], 0
jne short loc_54015b
mov eax, 1
ret
loc_54015b:
xor eax, eax
ret
loc_54015e:
jmp near ptr CPad__LeftShoulder1JustDown
loc_540163:
xor al, al
ret
db 08Bh,0FFh
loc_540168:
dd offset loc_540147
db 047h,01h,054h,00h,05Eh,01h,054h,00h,047h,01h,054h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
