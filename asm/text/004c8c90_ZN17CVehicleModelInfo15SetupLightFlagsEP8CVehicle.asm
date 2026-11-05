.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo11ms_lightsOnE:byte
extern unk_b4e3e9:byte
extern unk_b4e3ea:byte
extern unk_b4e3eb:byte
public _ZN17CVehicleModelInfo15SetupLightFlagsEP8CVehicle
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo15SetupLightFlagsEP8CVehicle:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + 0584h]
and cl, 1
mov byte ptr ds:[unk_b4e3e9], cl
mov dl, byte ptr [eax + 0584h]
shr dl, 1
and dl, 1
mov byte ptr ds:[_ZN17CVehicleModelInfo11ms_lightsOnE], dl
mov cl, byte ptr [eax + 0584h]
shr cl, 2
and cl, 1
mov byte ptr ds:[unk_b4e3eb], cl
mov dl, byte ptr [eax + 0584h]
shr dl, 3
and dl, 1
mov byte ptr ds:[unk_b4e3ea], dl
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
