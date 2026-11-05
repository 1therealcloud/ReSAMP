.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTrafficLights20FindTrafficLightTypeEP7CEntity:near
extern sub_49d4d0:near
public _sub_49D580
.text segment byte public use32 'CODE'
_sub_49D580:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN14CTrafficLights20FindTrafficLightTypeEP7CEntity
fstp dword ptr [esp]
call near ptr sub_49d4d0
add esp, 4
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
