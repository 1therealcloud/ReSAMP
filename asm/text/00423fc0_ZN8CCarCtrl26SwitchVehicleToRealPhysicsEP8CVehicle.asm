.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle
.text segment byte public use32 'CODE'
_ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + 036h]
and cl, 7
or cl, 018h
mov byte ptr [eax + 036h], cl
xor cl, cl
mov byte ptr [eax + 03BBh], cl
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 07D0h
mov dword ptr [eax + 03ACh], edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [eax + 03B0h], edx
mov byte ptr [eax + 0B8h], cl
ret
db 090h,090h,090h
.text ends
end
