.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
extern _nodeNamePluginOffset:byte
public _pl253F2FE_write
.text segment byte public use32 'CODE'
_pl253F2FE_write:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr ds:[_nodeNamePluginOffset]
push esi
mov esi, dword ptr [esp + 8]
push eax
add edx, ecx
push edx
push esi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
