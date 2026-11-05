.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern _isxdigit:near
extern aHexValueTrunca:byte
public ?LexHex@CTokenize@D3DXShader@@IAEIPBDPAI@Z
public loc_76f057
public loc_76f077
public loc_76f084
public loc_76f088
public loc_76f089
public loc_76f08e
public loc_76f098
public loc_76f0bb
public loc_76f0bf
public loc_76f0c1
.text segment byte public use32 'CODE'
?LexHex@CTokenize@D3DXShader@@IAEIPBDPAI@Z:
mov eax, dword ptr [esp + 4]
push ebx
push edi
mov ebx, ecx
lea edi, [eax + 2]
cmp edi, dword ptr [ebx + 4]
jae near ptr loc_76f0bf
cmp byte ptr [eax], 030h
jne near ptr loc_76f0bf
cmp byte ptr [eax + 1], 078h
jne short loc_76f0bf
movsx eax, byte ptr [edi]
push eax
call near ptr _isxdigit
test eax, eax
pop ecx
je short loc_76f0bf
push esi
xor esi, esi
jmp short loc_76f089
loc_76f057:
movsx eax, byte ptr [edi]
push eax
call near ptr _isxdigit
test eax, eax
pop ecx
je short loc_76f08e
mov al, byte ptr [edi]
shl esi, 4
cmp al, 061h
jl short loc_76f077
movsx eax, al
lea esi, [esi + eax*1 - 057h]
jmp short loc_76f088
loc_76f077:
cmp al, 041h
movsx eax, al
jl short loc_76f084
lea esi, [esi + eax*1 - 037h]
jmp short loc_76f088
loc_76f084:
lea esi, [esi + eax*1 - 030h]
loc_76f088:
inc edi
loc_76f089:
cmp edi, dword ptr [ebx + 4]
jb short loc_76f057
loc_76f08e:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_76f098
mov dword ptr [eax], esi
loc_76f098:
sub edi, dword ptr [esp + 010h]
pop esi
cmp edi, 0Ah
jle short loc_76f0bb
push offset aHexValueTrunca
push 03EAh
lea eax, [ebx + 8]
push eax
push dword ptr [ebx + 030h]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_76f0bb:
mov eax, edi
jmp short loc_76f0c1
loc_76f0bf:
xor eax, eax
loc_76f0c1:
pop edi
pop ebx
ret 8
.text ends
end
