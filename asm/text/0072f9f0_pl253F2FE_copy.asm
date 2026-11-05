.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _nodeNamePluginOffset:byte
extern strncpy:near
public _pl253F2FE_copy
.text segment byte public use32 'CODE'
_pl253F2FE_copy:
mov eax, dword ptr ds:[_nodeNamePluginOffset]
mov ecx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
lea edx, [eax + ecx*1]
push 017h
push edx
add eax, esi
push eax
call near ptr strncpy
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
