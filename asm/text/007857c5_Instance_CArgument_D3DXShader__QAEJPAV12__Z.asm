.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z
public loc_7857d4
public loc_7857fa
.text segment byte public use32 'CODE'
?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_7857d4
mov eax, 080004005h
jmp short loc_7857fa
loc_7857d4:
mov edx, dword ptr [eax + 044h]
mov dword ptr [ecx + 044h], edx
mov edx, dword ptr [eax + 048h]
mov dword ptr [ecx + 048h], edx
mov edx, dword ptr [eax + 04Ch]
mov dword ptr [ecx + 04Ch], edx
mov edx, dword ptr [eax + 050h]
mov dword ptr [ecx + 050h], edx
mov edx, dword ptr [eax + 054h]
mov dword ptr [ecx + 054h], edx
mov eax, dword ptr [eax + 058h]
mov dword ptr [ecx + 058h], eax
xor eax, eax
loc_7857fa:
ret 4
.text ends
end
