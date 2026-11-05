.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern aUnexpectedEl_1:byte
extern aUnexpectedElse:byte
public ?DoElse@CPreProcessor@D3DXShader@@IAEJXZ
public loc_76c20d
public loc_76c21c
public loc_76c23a
public loc_76c248
.text segment byte public use32 'CODE'
?DoElse@CPreProcessor@D3DXShader@@IAEJXZ:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 050h]
mov eax, dword ptr [eax + 038h]
xor ecx, ecx
cmp eax, ecx
jne short loc_76c20d
push offset aUnexpectedElse
push 05E5h
jmp short loc_76c21c
loc_76c20d:
cmp dword ptr [eax + 8], ecx
je short loc_76c23a
push offset aUnexpectedEl_1
push 05EAh
loc_76c21c:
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
loc_76c23a:
xor edx, edx
inc edx
cmp dword ptr [eax], ecx
jne short loc_76c248
cmp dword ptr [eax + 4], ecx
je short loc_76c248
mov ecx, edx
loc_76c248:
mov dword ptr [esi + 03Ch], ecx
mov dword ptr [eax], edx
mov dword ptr [eax + 8], edx
xor eax, eax
pop esi
ret
.text ends
end
