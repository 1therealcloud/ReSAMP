.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPointLights27RemoveLightsAffectingObjectEv:near
public _ZN9CRenderer22RemoveVehiclePedLightsEP9CPhysicalb
public loc_5533a2
.text segment byte public use32 'CODE'
_ZN9CRenderer22RemoveVehiclePedLightsEP9CPhysicalb:
mov eax, dword ptr [esp + 4]
test dword ptr [eax + 040h], 020000000h
jne short loc_5533a2
jmp near ptr _ZN12CPointLights27RemoveLightsAffectingObjectEv
loc_5533a2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
