.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fAircraftMaxHeight:byte
extern fMinusOne:byte
extern unk_858b58:byte
extern unk_858c4c:byte
extern unk_858f4c:byte
extern unk_86cd80:byte
public _ZN8CVehicle18HeightAboveCeilingEf12eFlightModel
public loc_6d262c
public loc_6d263d
public loc_6d2646
public loc_6d2664
.text segment byte public use32 'CODE'
_ZN8CVehicle18HeightAboveCeilingEf12eFlightModel:
mov eax, dword ptr [esp + 8]
cmp eax, 1
je short loc_6d262c
cmp eax, 2
je short loc_6d262c
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fAircraftMaxHeight]
fnstsw ax
test ah, 5
jnp short loc_6d263d
fld dword ptr [esp + 4]
fsub dword ptr ds:[fAircraftMaxHeight]
ret 8
loc_6d262c:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858b58]
fnstsw ax
test ah, 5
jp short loc_6d2646
loc_6d263d:
fld dword ptr ds:[fMinusOne]
ret 8
loc_6d2646:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[unk_858f4c]
fld dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp short loc_6d2664
fsub dword ptr ds:[unk_858b58]
ret 8
loc_6d2664:
fcomp dword ptr ds:[unk_86cd80]
fnstsw ax
test ah, 5
jnp short loc_6d263d
fld dword ptr [esp + 4]
fsub dword ptr ds:[unk_858c4c]
fadd dword ptr ds:[unk_858b58]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
