.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z19RemoveWindowAlphaCBP10RpMaterialPv
public loc_4c83df
.text segment byte public use32 'CODE'
_Z19RemoveWindowAlphaCBP10RpMaterialPv:
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + 7], 0FFh
jae short loc_4c83df
mov ecx, dword ptr [esp + 8]
push esi
mov esi, dword ptr [ecx]
push edi
lea edx, [eax + 4]
mov dword ptr [esi], edx
mov edi, dword ptr [ecx]
add edi, 4
mov dword ptr [ecx], edi
mov esi, edi
mov edi, dword ptr [edx]
mov dword ptr [esi], edi
add dword ptr [ecx], 4
pop edi
mov dword ptr [edx], 0
pop esi
loc_4c83df:
ret
.text ends
end
