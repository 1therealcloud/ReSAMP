.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17IsPedPointerValidP4CPed:near
extern _Z19IsDummyPointerValidP6CDummy:near
extern _Z20IsObjectPointerValidP7CObject:near
extern _Z21IsVehiclePointerValidP8CVehicle:near
extern _Z22IsBuildingPointerValidP9CBuilding:near
public _Z20IsEntityPointerValidP7CEntity
public loc_53332c
public loc_533335
public loc_53333e
public loc_533347
public loc_533350
public loc_533359
public loc_53335c
public loc_533360
.text segment byte public use32 'CODE'
_Z20IsEntityPointerValidP7CEntity:
mov eax, dword ptr [esp + 4]
test eax, eax
db 074h,044h ; je 0x53335c
xor ecx, ecx
mov cl, byte ptr [eax + 036h]
and ecx, 7
cmp ecx, 6
db 077h,037h ; ja 0x53335c
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x533360]
dd offset loc_533360
loc_53332c:
mov dword ptr [esp + 4], eax
jmp near ptr _Z22IsBuildingPointerValidP9CBuilding
loc_533335:
mov dword ptr [esp + 4], eax
jmp near ptr _Z21IsVehiclePointerValidP8CVehicle
loc_53333e:
mov dword ptr [esp + 4], eax
jmp near ptr _Z17IsPedPointerValidP4CPed
loc_533347:
mov dword ptr [esp + 4], eax
jmp near ptr _Z20IsObjectPointerValidP7CObject
loc_533350:
mov dword ptr [esp + 4], eax
jmp near ptr _Z19IsDummyPointerValidP6CDummy
loc_533359:
mov al, 1
ret
loc_53335c:
xor al, al
ret
nop
loc_533360:
dd offset loc_53335c
dd offset loc_53332c
dd offset loc_533335
dd offset loc_53333e
dd offset loc_533347
dd offset loc_533350
dd offset loc_533359
nop
nop
nop
nop
.text ends
end
