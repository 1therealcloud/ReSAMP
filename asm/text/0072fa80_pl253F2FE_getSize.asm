.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _nodeNamePluginOffset:byte
public _pl253F2FE_getSize
public loc_72faa1
.text segment byte public use32 'CODE'
_pl253F2FE_getSize:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_nodeNamePluginOffset]
add eax, ecx
test eax, eax
je short loc_72faa1
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0120h]
add esp, 4
ret
loc_72faa1:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
