.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _tolower:near
public ?LexFloatSuffix@CTokenize@D3DXShader@@IAEIPBDPAUD3DXTOKEN@2@@Z
public loc_76ea64
public loc_76ea7b
public loc_76ea7d
public loc_76ea81
public loc_76ea8b
public loc_76ea8f
.text segment byte public use32 'CODE'
?LexFloatSuffix@CTokenize@D3DXShader@@IAEIPBDPAUD3DXTOKEN@2@@Z:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
cmp esi, dword ptr [ecx + 4]
push edi
push 5
mov edi, esi
pop ebx
jb short loc_76ea64
xor eax, eax
jmp short loc_76ea8f
loc_76ea64:
movsx eax, byte ptr [esi]
push eax
call near ptr _tolower
sub eax, 066h
pop ecx
je short loc_76ea7b
dec eax
dec eax
jne short loc_76ea81
push 6
jmp short loc_76ea7d
loc_76ea7b:
push 7
loc_76ea7d:
pop ebx
lea edi, [esi + 1]
loc_76ea81:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_76ea8b
mov dword ptr [eax], ebx
loc_76ea8b:
mov eax, edi
sub eax, esi
loc_76ea8f:
pop edi
pop esi
pop ebx
ret 8
.text ends
end
