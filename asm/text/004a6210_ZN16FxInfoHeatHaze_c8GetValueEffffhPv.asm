.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16FxInfoHeatHaze_c8GetValueEffffhPv
.text segment byte public use32 'CODE'
_ZN16FxInfoHeatHaze_c8GetValueEffffhPv:
mov eax, dword ptr [esp + 018h]
mov byte ptr [eax + 036h], 1
ret 018h
db 090h,090h,090h,090h,090h
.text ends
end
