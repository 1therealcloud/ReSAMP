.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins21ms_atomicPluginOffsetE:byte
extern _ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE:byte
public _sub_732DE0
public loc_732e00
.text segment byte public use32 'CODE'
_sub_732DE0:
fld dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
fcomp dword ptr ds:[_ZN18CVisibilityPlugins33ms_vehicleLod0RenderMultiPassDistE]
fnstsw ax
test ah, 5
mov eax, dword ptr ds:[_ZN18CVisibilityPlugins21ms_atomicPluginOffsetE]
jp short loc_732e00
and byte ptr [eax + ecx*1 + 3], 0DFh
ret
loc_732e00:
or byte ptr [eax + ecx*1 + 3], 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
