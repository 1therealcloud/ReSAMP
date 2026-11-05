.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleAnimGroup8GetGroupEi:near
extern _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE:byte
extern sub_6e3c80:near
public sub_64e4b0
.text segment byte public use32 'CODE'
sub_64e4b0:
push esi
mov esi, dword ptr [esp + 8]
imul esi, esi, 094h
push edi
mov edi, dword ptr [esp + 010h]
lea esi, [esi + _ZN21CVehicleAnimGroupData19m_vehicleAnimGroupsE]
push edi
mov ecx, esi
call near ptr _ZN17CVehicleAnimGroup8GetGroupEi
push edi
mov ecx, esi
call near ptr sub_6e3c80
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
