.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _nodeNamePluginOffset:byte
public _pl253F2FE_read
.text segment byte public use32 'CODE'
_pl253F2FE_read:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr ds:[_nodeNamePluginOffset]
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 014h]
lea esi, [ecx + eax*1]
push edi
push esi
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
mov byte ptr [esi + edi*1], 0
pop edi
pop esi
mov eax, ebx
pop ebx
ret
db 090h,090h,090h
.text ends
end
