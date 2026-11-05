.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern aInvalidSwizzle:byte
public ?DecodeSwizzle@CAssembler@D3DXShader@@IAEKPAUD3DXTOKEN@2@@Z
public loc_7706dc
public loc_7706fe
public loc_770700
public loc_770701
public loc_77071a
public loc_77073d
public loc_77073f
public loc_770742
public loc_77074d
public loc_770751
public loc_770756
public loc_77075b
public loc_770760
.text segment byte public use32 'CODE'
?DecodeSwizzle@CAssembler@D3DXShader@@IAEKPAUD3DXTOKEN@2@@Z:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 8]
push ebx
push esi
mov esi, dword ptr [eax + 8]
push edi
xor edi, edi
cmp esi, edi
mov ebx, ecx
mov dword ptr [ebp - 8], edi
mov eax, esi
je near ptr loc_77075b
cmp byte ptr [esi], 0
je near ptr loc_77075b
mov dword ptr [ebp - 4], 010h
loc_7706dc:
mov dl, byte ptr [eax]
test dl, dl
je short loc_770701
movsx edx, dl
cmp edx, 077h
jg short loc_770742
je short loc_77073d
sub edx, 061h
je short loc_77073d
dec edx
je short loc_77074d
sub edx, 5
je short loc_770751
sub edx, 0Bh
jne short loc_77071a
loc_7706fe:
xor edi, edi
loc_770700:
inc eax
loc_770701:
mov ecx, dword ptr [ebp - 4]
add dword ptr [ebp - 4], 2
mov edx, edi
shl edx, cl
or dword ptr [ebp - 8], edx
cmp dword ptr [ebp - 4], 018h
jb short loc_7706dc
cmp byte ptr [eax], 0
je short loc_770756
loc_77071a:
push esi
push offset aInvalidSwizzle
push 07D4h
push dword ptr [ebp + 8]
push dword ptr [ebx]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
mov dword ptr [ebx + 04Ch], 1
xor eax, eax
jmp short loc_770760
loc_77073d:
push 3
loc_77073f:
pop edi
jmp short loc_770700
loc_770742:
sub edx, 078h
je short loc_7706fe
dec edx
je short loc_770751
dec edx
jne short loc_77071a
loc_77074d:
push 2
jmp short loc_77073f
loc_770751:
xor edi, edi
inc edi
jmp short loc_770700
loc_770756:
mov eax, dword ptr [ebp - 8]
jmp short loc_770760
loc_77075b:
mov eax, 0E40000h
loc_770760:
pop edi
pop esi
pop ebx
leave
ret 4
.text ends
end
