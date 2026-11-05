.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_858b3c:byte
extern unk_858ca0:byte
public dummy_65EF30
public loc_65ef40
public loc_65ef47
public loc_65ef4e
public loc_65ef55
public loc_65ef5c
.text segment byte public use32 'CODE'
dummy_65EF30:
mov eax, dword ptr [esp + 4]
cmp eax, 7
db 077h,01Ch ; ja 0x65ef55
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x65ef5c]
dd offset loc_65ef5c
loc_65ef40:
fld dword ptr ds:[fOne]
ret
loc_65ef47:
fld dword ptr ds:[unk_858ca0]
ret
loc_65ef4e:
fld dword ptr ds:[unk_858b3c]
ret
loc_65ef55:
fld dword ptr ds:[fZero]
ret
loc_65ef5c:
dd offset loc_65ef55
dd offset loc_65ef55
dd offset loc_65ef55
dd offset loc_65ef55
dd offset loc_65ef40
dd offset loc_65ef55
dd offset loc_65ef47
dd offset loc_65ef4e
nop
nop
nop
nop
.text ends
end
