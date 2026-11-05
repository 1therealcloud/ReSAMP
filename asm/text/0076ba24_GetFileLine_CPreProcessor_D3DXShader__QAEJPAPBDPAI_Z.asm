.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?GetFileLine@CPreProcessor@D3DXShader@@QAEJPAPBDPAI@Z
public loc_76ba34
public loc_76ba44
.text segment byte public use32 'CODE'
?GetFileLine@CPreProcessor@D3DXShader@@QAEJPAPBDPAI@Z:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_76ba34
mov edx, dword ptr [ecx + 054h]
mov edx, dword ptr [edx + 018h]
mov dword ptr [eax], edx
loc_76ba34:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_76ba44
mov ecx, dword ptr [ecx + 054h]
mov ecx, dword ptr [ecx + 01Ch]
mov dword ptr [eax], ecx
loc_76ba44:
xor eax, eax
ret 8
.text ends
end
