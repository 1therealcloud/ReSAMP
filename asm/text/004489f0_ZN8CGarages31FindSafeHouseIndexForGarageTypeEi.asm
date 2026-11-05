.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi
public loc_448a03
public loc_448a09
public loc_448a0f
public loc_448a15
public loc_448a1b
public loc_448a21
public loc_448a27
public loc_448a2d
public loc_448a33
public loc_448a39
public loc_448a3f
public loc_448a45
public loc_448a4b
public loc_448a51
public loc_448a57
public loc_448a5d
public loc_448a63
public loc_448a69
public loc_448a6f
public loc_448a75
public loc_448a78
.text segment byte public use32 'CODE'
_ZN8CGarages31FindSafeHouseIndexForGarageTypeEi:
mov eax, dword ptr [esp + 4]
add eax, -010h
cmp eax, 01Dh
db 077h,079h ; ja 0x448a75
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x448a78]
dd offset loc_448a78
loc_448a03:
mov eax, 1
ret
loc_448a09:
mov eax, 2
ret
loc_448a0f:
mov eax, 3
ret
loc_448a15:
mov eax, 4
ret
loc_448a1b:
mov eax, 5
ret
loc_448a21:
mov eax, 6
ret
loc_448a27:
mov eax, 7
ret
loc_448a2d:
mov eax, 8
ret
loc_448a33:
mov eax, 9
ret
loc_448a39:
mov eax, 0Ah
ret
loc_448a3f:
mov eax, 0Bh
ret
loc_448a45:
mov eax, 0Ch
ret
loc_448a4b:
mov eax, 0Dh
ret
loc_448a51:
mov eax, 0Eh
ret
loc_448a57:
mov eax, 0Fh
ret
loc_448a5d:
mov eax, 010h
ret
loc_448a63:
mov eax, 011h
ret
loc_448a69:
mov eax, 012h
ret
loc_448a6f:
mov eax, 013h
ret
loc_448a75:
xor eax, eax
ret
loc_448a78:
dd offset loc_448a75
dd offset loc_448a03
dd offset loc_448a09
dd offset loc_448a75
dd offset loc_448a75
dd offset loc_448a75
dd offset loc_448a75
dd offset loc_448a75
dd offset loc_448a0f
dd offset loc_448a15
dd offset loc_448a1b
dd offset loc_448a21
dd offset loc_448a27
dd offset loc_448a2d
dd offset loc_448a33
dd offset loc_448a39
dd offset loc_448a3f
dd offset loc_448a45
dd offset loc_448a4b
dd offset loc_448a51
dd offset loc_448a75
dd offset loc_448a75
dd offset loc_448a75
dd offset loc_448a57
dd offset loc_448a5d
dd offset loc_448a63
dd offset loc_448a69
dd offset loc_448a75
dd offset loc_448a75
dd offset loc_448a6f
.text ends
end
