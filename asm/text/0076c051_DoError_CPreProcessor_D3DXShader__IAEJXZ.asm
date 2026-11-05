.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ:near
extern aErrorS:byte
public ?DoError@CPreProcessor@D3DXShader@@IAEJXZ
public loc_76c074
public loc_76c07e
public loc_76c07f
public loc_76c086
public loc_76c091
public loc_76c0b2
public loc_76c0d0
public loc_76c0e2
public loc_76c0e5
public loc_76c0ee
public loc_76c121
.text segment byte public use32 'CODE'
?DoError@CPreProcessor@D3DXShader@@IAEJXZ:
push ebp
mov ebp, esp
sub esp, 0104h
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 054h]
mov esi, dword ptr [ecx]
call near ptr ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ
cmp dword ptr [edi + 038h], 0
je near ptr loc_76c121
jmp short loc_76c07f
loc_76c074:
mov al, byte ptr [esi]
cmp al, 020h
je short loc_76c07e
cmp al, 9
jne short loc_76c086
loc_76c07e:
inc esi
loc_76c07f:
mov eax, dword ptr [edi + 054h]
cmp esi, dword ptr [eax]
jb short loc_76c074
loc_76c086:
and dword ptr [ebp - 4], 0
lea edx, [esi + 2]
lea eax, [esi + 1]
push ebx
loc_76c091:
mov ecx, dword ptr [edi + 054h]
mov ebx, dword ptr [ecx]
cmp esi, ebx
jae short loc_76c0ee
mov cl, byte ptr [esi]
cmp cl, 05Ch
jne short loc_76c0d0
cmp eax, ebx
jae short loc_76c0b2
cmp byte ptr [eax], 0Ah
jne short loc_76c0b2
inc esi
inc esi
inc eax
inc eax
inc edx
inc edx
jmp short loc_76c0e5
loc_76c0b2:
cmp cl, 05Ch
jne short loc_76c0d0
cmp edx, ebx
jae short loc_76c0d0
cmp byte ptr [eax], 0Dh
jne short loc_76c0d0
cmp byte ptr [edx], 0Ah
jne short loc_76c0d0
add esi, 3
add eax, 3
add edx, 3
jmp short loc_76c0e5
loc_76c0d0:
cmp cl, 0Dh
je short loc_76c0e2
mov ebx, dword ptr [ebp - 4]
inc dword ptr [ebp - 4]
mov byte ptr [ebp + ebx*1 - 0104h], cl
loc_76c0e2:
inc esi
inc eax
inc edx
loc_76c0e5:
cmp dword ptr [ebp - 4], 0FFh
jb short loc_76c091
loc_76c0ee:
mov eax, dword ptr [ebp - 4]
and byte ptr [ebp + eax*1 - 0104h], 0
lea eax, [ebp - 0104h]
push eax
push offset aErrorS
push 0
lea eax, [edi + 060h]
push eax
lea eax, [edi + 4]
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
xor eax, eax
inc eax
mov dword ptr [edi + 030h], eax
mov dword ptr [edi + 02Ch], eax
pop ebx
loc_76c121:
pop edi
xor eax, eax
pop esi
leave
ret
.text ends
end
