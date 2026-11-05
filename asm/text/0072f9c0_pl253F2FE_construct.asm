.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _nodeNamePluginOffset:byte
public _pl253F2FE_construct
public loc_72f9d2
.text segment byte public use32 'CODE'
_pl253F2FE_construct:
mov ecx, dword ptr ds:[_nodeNamePluginOffset]
test ecx, ecx
mov eax, dword ptr [esp + 4]
jle short loc_72f9d2
mov byte ptr [ecx + eax*1], 0
loc_72f9d2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
