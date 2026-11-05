.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z14_rwMemoryClosev:near
extern _Z18_rwFileSystemClosev:near
extern _Z22_rwPluginRegistryClosev:near
extern unk_c97b20:byte
public _Z12RwEngineTermv
public loc_7f3163
.text segment byte public use32 'CODE'
_Z12RwEngineTermv:
mov ecx, dword ptr ds:[unk_c97b20]
xor eax, eax
test ecx, ecx
sete al
push esi
mov esi, eax
test esi, esi
je short loc_7f3163
call near ptr _Z22_rwPluginRegistryClosev
call near ptr _Z18_rwFileSystemClosev
call near ptr _Z14_rwMemoryClosev
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dword ptr [ecx + 0150h], 0
loc_7f3163:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
