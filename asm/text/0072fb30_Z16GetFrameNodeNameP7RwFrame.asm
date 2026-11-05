.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _nodeNamePluginOffset:byte
public _Z16GetFrameNodeNameP7RwFrame
public loc_72fb40
.text segment byte public use32 'CODE'
_Z16GetFrameNodeNameP7RwFrame:
mov eax, dword ptr ds:[_nodeNamePluginOffset]
test eax, eax
jle short loc_72fb40
mov ecx, dword ptr [esp + 4]
add eax, ecx
ret
loc_72fb40:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
