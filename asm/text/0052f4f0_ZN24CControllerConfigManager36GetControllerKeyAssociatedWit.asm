.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager36GetControllerKeyAssociatedWithActionE18e_ControllerAction15eControllerType
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager36GetControllerKeyAssociatedWithActionE18e_ControllerAction15eControllerType:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
lea eax, [eax + edx*4]
mov eax, dword ptr [ecx + eax*8 + 0B70h]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
