.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager34GetMouseButtonAssociatedWithActionE18e_ControllerAction
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager34GetMouseButtonAssociatedWithActionE18e_ControllerAction:
mov eax, dword ptr [esp + 4]
add eax, 05Ch
shl eax, 5
mov eax, dword ptr [eax + ecx*1]
ret 4
.text ends
end
