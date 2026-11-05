.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isalpha:near
extern _isdigit:near
extern aColor_0:byte
extern aDepth_0:byte
extern aDiffuse_0:byte
extern aFog_0:byte
extern aInputSemanticS:byte
extern aInvalidInputSe:byte
extern aInvalidOutputS:byte
extern aInvalidReferen:byte
extern aPosition_0:byte
extern aPsize_0:byte
extern aSpecular_0:byte
extern aTexcoord_0:byte
extern atoi:near
extern strcasecmp:near
extern strncpy:near
extern sub_7899a1:near
extern sub_789a10:near
extern unk_8dcff8:byte
public sub_7a698e
public loc_7a69c8
public loc_7a69dc
public loc_7a69ea
public loc_7a69f3
public loc_7a69f9
public loc_7a6a0e
public loc_7a6a1b
public loc_7a6a26
public loc_7a6a86
public loc_7a6ac0
public loc_7a6ac6
public loc_7a6aca
public loc_7a6aea
public loc_7a6b26
public loc_7a6b30
public loc_7a6b35
public loc_7a6b5b
public loc_7a6b81
public loc_7a6b88
public loc_7a6b98
public loc_7a6bab
public loc_7a6be1
public loc_7a6c0e
public loc_7a6c13
public loc_7a6c33
public loc_7a6c3a
public loc_7a6c4a
public loc_7a6c54
public loc_7a6c5f
public loc_7a6c67
public loc_7a6c6e
public loc_7a6c74
public loc_7a6c7f
.text segment byte public use32 'CODE'
sub_7a698e:
push ebp
mov ebp, esp
sub esp, 02Ch
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 04Ch]
push ebx
push esi
push edi
push 01Fh
push dword ptr [eax + 018h]
lea eax, [ebp - 02Ch]
xor edi, edi
push eax
mov dword ptr [ebp - 8], ecx
xor esi, esi
mov dword ptr [ebp - 0Ch], edi
mov dword ptr [ebp - 4], edi
call near ptr strncpy
and byte ptr [ebp - 0Dh], 0
add esp, 0Ch
cmp byte ptr [ebp - 02Ch], 0
lea ebx, [ebp - 02Ch]
je short loc_7a69ea
loc_7a69c8:
movsx eax, byte ptr [ebx]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
je short loc_7a69dc
inc ebx
cmp byte ptr [ebx], 0
jne short loc_7a69c8
loc_7a69dc:
cmp byte ptr [ebx], 0
je short loc_7a69f3
push ebx
call near ptr atoi
pop ecx
mov edi, eax
loc_7a69ea:
cmp byte ptr [ebx], 0
je short loc_7a69f3
and byte ptr [ebx], 0
inc ebx
loc_7a69f3:
mov al, byte ptr [ebx]
test al, al
je short loc_7a6a1b
loc_7a69f9:
movsx eax, al
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_7a6a0e
inc ebx
mov al, byte ptr [ebx]
test al, al
jne short loc_7a69f9
loc_7a6a0e:
cmp byte ptr [ebx], 0
je short loc_7a6a1b
mov ebx, dword ptr [ebp + 8]
or edi, 0FFFFFFFFh
jmp short loc_7a6a26
loc_7a6a1b:
mov ebx, dword ptr [ebp + 8]
mov eax, dword ptr [ebx + 054h]
shr eax, 2
add edi, eax
loc_7a6a26:
mov edx, dword ptr [ebp - 8]
mov eax, dword ptr [ebx]
mov ecx, dword ptr [edx + 010h]
mov ecx, dword ptr [ecx + eax*4]
mov eax, dword ptr [ebx + 050h]
cmp eax, -1
je short loc_7a6a86
movzx edi, byte ptr [ebx + 051h]
and eax, 0FFh
mov ecx, eax
cmp ecx, 4
mov dword ptr [ebp - 4], ecx
jne near ptr loc_7a6c67
lea eax, [edx + 013Ch]
cmp dword ptr [eax], 0
jne near ptr loc_7a6c74
cmp dword ptr [ebp + 0Ch], 0
jne near ptr loc_7a6c74
xor esi, esi
push edi
inc esi
mov dword ptr [eax], esi
lea eax, [ebp - 02Ch]
push eax
push offset aInvalidReferen
push 01196h
push dword ptr [ebx + 04Ch]
push edx
jmp near ptr loc_7a6c5f
loc_7a6a86:
mov ecx, dword ptr [ecx + 4]
test cl, 8
je near ptr loc_7a6be1
test ch, 1
jne near ptr loc_7a6be1
lea eax, [ebp - 02Ch]
push offset aColor_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a6aca
cmp dword ptr [ebp + 0Ch], eax
mov dword ptr [ebp - 4], 1
je short loc_7a6ac0
push 2
pop eax
jmp short loc_7a6ac6
loc_7a6ac0:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 06Ch]
loc_7a6ac6:
cmp edi, eax
jmp short loc_7a6b30
loc_7a6aca:
lea eax, [ebp - 02Ch]
push offset aTexcoord_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a6aea
mov dword ptr [ebp - 4], 3
cmp edi, 8
jmp short loc_7a6b30
loc_7a6aea:
lea eax, [ebp - 02Ch]
push offset aPosition_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
je short loc_7a6b26
lea eax, [ebp - 02Ch]
push offset aFog_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
je short loc_7a6b26
lea eax, [ebp - 02Ch]
push offset aPsize_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a6b35
loc_7a6b26:
mov dword ptr [ebp - 4], 4
cmp edi, 1
loc_7a6b30:
sbb esi, esi
inc esi
jmp short loc_7a6b88
loc_7a6b35:
lea eax, [ebp - 02Ch]
push offset aDiffuse_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a6b5b
inc eax
cmp edi, eax
sbb esi, esi
inc esi
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 0Ch], eax
jne short loc_7a6b88
xor edi, edi
jmp short loc_7a6b88
loc_7a6b5b:
lea eax, [ebp - 02Ch]
push offset aSpecular_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a6b81
inc eax
cmp edi, eax
sbb esi, esi
inc esi
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 0Ch], eax
jne short loc_7a6b88
mov edi, eax
jmp short loc_7a6b88
loc_7a6b81:
and dword ptr [ebp - 4], 0
xor esi, esi
inc esi
loc_7a6b88:
cmp dword ptr [ebp + 0Ch], 0
je short loc_7a6b98
cmp dword ptr [ebx + 0Ch], 0
jne near ptr loc_7a6c67
loc_7a6b98:
test esi, esi
je short loc_7a6bab
push edi
lea eax, [ebp - 02Ch]
push eax
push offset aInvalidInputSe
jmp near ptr loc_7a6c54
loc_7a6bab:
cmp dword ptr [ebp - 0Ch], 0
je near ptr loc_7a6c67
mov eax, dword ptr [ebp - 4]
push edi
push dword ptr [eax*4 + unk_8dcff8]
lea eax, [ebp - 02Ch]
push eax
push offset aInputSemanticS
push 01261h
push dword ptr [ebx + 04Ch]
push dword ptr [ebp - 8]
call near ptr sub_789a10
add esp, 01Ch
jmp near ptr loc_7a6c67
loc_7a6be1:
test cl, 010h
je near ptr loc_7a6c6e
lea eax, [ebp - 02Ch]
push offset aColor_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a6c13
mov eax, dword ptr [ebp - 8]
cmp edi, dword ptr [eax + 084h]
mov dword ptr [ebp - 4], 1
loc_7a6c0e:
sbb esi, esi
inc esi
jmp short loc_7a6c3a
loc_7a6c13:
lea eax, [ebp - 02Ch]
push offset aDepth_0
push eax
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7a6c33
mov dword ptr [ebp - 4], 2
cmp edi, 1
jmp short loc_7a6c0e
loc_7a6c33:
and dword ptr [ebp - 4], 0
xor esi, esi
inc esi
loc_7a6c3a:
test esi, esi
je short loc_7a6c67
cmp dword ptr [ebp + 0Ch], 0
je short loc_7a6c4a
cmp dword ptr [ebx + 0Ch], 0
jne short loc_7a6c67
loc_7a6c4a:
push edi
lea eax, [ebp - 02Ch]
push eax
push offset aInvalidOutputS
loc_7a6c54:
push 01196h
push dword ptr [ebx + 04Ch]
push dword ptr [ebp - 8]
loc_7a6c5f:
call near ptr sub_7899a1
add esp, 018h
loc_7a6c67:
mov ecx, dword ptr [ebp - 4]
test ecx, ecx
jne short loc_7a6c74
loc_7a6c6e:
mov ecx, dword ptr [ebp - 4]
xor esi, esi
inc esi
loc_7a6c74:
cmp edi, 0FFFFh
jbe short loc_7a6c7f
xor esi, esi
inc esi
loc_7a6c7f:
or edi, 0FFFFFF00h
shl edi, 8
and ecx, 0FFh
or edi, ecx
mov eax, esi
mov dword ptr [ebx + 050h], edi
neg eax
pop edi
sbb eax, eax
pop esi
and eax, 080004005h
pop ebx
leave
ret 8
.text ends
end
