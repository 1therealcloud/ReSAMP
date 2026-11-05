.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbc24:byte
extern unk_8cbc28:byte
public _ZN21CAEVehicleAudioEntity19UpdateGasPedalAudioEP8CVehiclei
public loc_4f5ed5
public loc_4f5edb
public loc_4f5f06
public loc_4f5f1f
public loc_4f5f21
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity19UpdateGasPedalAudioEP8CVehiclei:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 049Ch]
mov ecx, dword ptr [esp + 8]
test ecx, ecx
fabs
fstp dword ptr [esp + 4]
je short loc_4f5ed5
cmp ecx, 9
jne short loc_4f5f21
lea ecx, [eax + 0808h]
jmp short loc_4f5edb
loc_4f5ed5:
lea ecx, [eax + 0964h]
loc_4f5edb:
fld dword ptr [esp + 4]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_4f5f06
fld dword ptr ds:[unk_8cbc24]
fadd dword ptr [ecx]
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 5
jnp short loc_4f5f1f
fstp st(0)
fld dword ptr [esp + 4]
fstp dword ptr [ecx]
ret 8
loc_4f5f06:
fld dword ptr [ecx]
fsub dword ptr ds:[unk_8cbc28]
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 041h
je short loc_4f5f1f
fstp st(0)
fld dword ptr [esp + 4]
loc_4f5f1f:
fstp dword ptr [ecx]
loc_4f5f21:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
