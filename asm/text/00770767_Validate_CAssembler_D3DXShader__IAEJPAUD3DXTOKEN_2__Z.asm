.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?Validate@CAssembler@D3DXShader@@IAEJPAUD3DXTOKEN@2@@Z
public loc_7707a8
public loc_7707b0
public loc_7707b2
.text segment byte public use32 'CODE'
?Validate@CAssembler@D3DXShader@@IAEJPAUD3DXTOKEN@2@@Z:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 8]
test edi, edi
je short loc_7707b0
mov edx, dword ptr [esi + 064h]
mov ecx, dword ptr [esi + 05Ch]
cmp edx, ecx
jae short loc_7707b0
mov eax, dword ptr [esp + 0Ch]
push ebx
sub ecx, edx
push ecx
mov ecx, dword ptr [esi + 058h]
lea ecx, [ecx + edx*4]
push ecx
mov dword ptr [esi + 030h], eax
push dword ptr [eax + 014h]
mov ebx, dword ptr [edi]
push dword ptr [eax + 010h]
push edi
call dword ptr [ebx + 010h]
test eax, eax
pop ebx
jge short loc_7707a8
xor ecx, ecx
inc ecx
mov dword ptr [esi + 04Ch], ecx
mov dword ptr [esi + 050h], ecx
loc_7707a8:
mov ecx, dword ptr [esi + 05Ch]
mov dword ptr [esi + 064h], ecx
jmp short loc_7707b2
loc_7707b0:
xor eax, eax
loc_7707b2:
pop edi
pop esi
ret 4
.text ends
end
