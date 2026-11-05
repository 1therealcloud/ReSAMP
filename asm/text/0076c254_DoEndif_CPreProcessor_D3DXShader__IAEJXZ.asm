.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_GCPPConditional@D3DXShader@@QAEPAXI@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern aUnexpectedEndi:byte
public ?DoEndif@CPreProcessor@D3DXShader@@IAEJXZ
public loc_76c289
.text segment byte public use32 'CODE'
?DoEndif@CPreProcessor@D3DXShader@@IAEJXZ:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 050h]
mov ecx, dword ptr [eax + 038h]
test ecx, ecx
jne short loc_76c289
push offset aUnexpectedEndi
push 05E6h
lea eax, [esi + 060h]
push eax
lea eax, [esi + 4]
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 02Ch], 1
mov eax, 080004005h
pop esi
ret
loc_76c289:
mov edx, dword ptr [ecx + 4]
mov dword ptr [esi + 03Ch], edx
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [eax + 038h], edx
and dword ptr [ecx + 0Ch], 0
push 1
call near ptr ??_GCPPConditional@D3DXShader@@QAEPAXI@Z
xor eax, eax
pop esi
ret
.text ends
end
