.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_690cc0
public loc_690cd0
public loc_690cd6
public loc_690cdc
public loc_690ce2
public loc_690ce8
public loc_690cee
public loc_690cf4
public loc_690cf8
.text segment byte public use32 'CODE'
sub_690cc0:
mov eax, dword ptr [esp + 4]
cmp eax, 8
db 077h,02Bh ; ja 0x690cf4
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x690cf8]
dd offset loc_690cf8
loc_690cd0:
mov eax, 09Ah
ret
loc_690cd6:
mov eax, 09Bh
ret
loc_690cdc:
mov eax, 09Ch
ret
loc_690ce2:
mov eax, 09Dh
ret
loc_690ce8:
mov eax, 0A0h
ret
loc_690cee:
mov eax, 0A1h
ret
loc_690cf4:
or eax, 0FFFFFFFFh
ret
loc_690cf8:
dd offset loc_690cd0
dd offset loc_690cd6
dd offset loc_690cdc
dd offset loc_690ce2
dd offset loc_690cdc
dd offset loc_690ce2
dd offset loc_690cf4
dd offset loc_690ce8
dd offset loc_690cee
nop
nop
nop
nop
.text ends
end
