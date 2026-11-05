.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _nodeNamePluginOffset:byte
extern strncpy:near
public _sub_72FB00
public loc_72fb25
.text segment byte public use32 'CODE'
_sub_72FB00:
mov eax, dword ptr ds:[_nodeNamePluginOffset]
test eax, eax
mov ecx, dword ptr [esp + 4]
push esi
lea esi, [eax + ecx*1]
jle short loc_72fb25
mov edx, dword ptr [esp + 0Ch]
push 017h
push edx
push esi
call near ptr strncpy
add esp, 0Ch
mov byte ptr [esi + 017h], 0
loc_72fb25:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
