.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g2dEffectPluginOffset:byte
public _Z25Get2DEffectAtomicCallbackP8RpAtomicPv
public loc_734871
.text segment byte public use32 'CODE'
_Z25Get2DEffectAtomicCallbackP8RpAtomicPv:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 018h]
mov edx, dword ptr ds:[g2dEffectPluginOffset]
mov ecx, dword ptr [edx + ecx*1]
test ecx, ecx
je short loc_734871
cmp dword ptr [ecx], 0
jbe short loc_734871
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
xor eax, eax
loc_734871:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
