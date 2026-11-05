.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?DoLine@CPreProcessor@D3DXShader@@IAEJIPBD@Z
public loc_76be76
public loc_76be84
.text segment byte public use32 'CODE'
?DoLine@CPreProcessor@D3DXShader@@IAEJIPBD@Z:
mov eax, dword ptr [ecx + 054h]
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 01Ch], edx
cmp dword ptr [ecx + 060h], 0Ch
je short loc_76be76
mov eax, dword ptr [ecx + 054h]
dec dword ptr [eax + 01Ch]
loc_76be76:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_76be84
mov ecx, dword ptr [ecx + 054h]
mov dword ptr [ecx + 018h], eax
loc_76be84:
xor eax, eax
ret 8
.text ends
end
