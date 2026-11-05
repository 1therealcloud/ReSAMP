.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern aInvalidMaskS:byte
public ?DecodeMask@CAssembler@D3DXShader@@IAEKPAUD3DXTOKEN@2@@Z
public loc_77061e
public loc_77063a
public loc_770641
public loc_77064a
public loc_770656
public loc_770660
public loc_77066b
public loc_770675
public loc_77067f
public loc_7706a2
public loc_7706a7
.text segment byte public use32 'CODE'
?DecodeMask@CAssembler@D3DXShader@@IAEKPAUD3DXTOKEN@2@@Z:
push ebp
mov ebp, esp
push ecx
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ecx + 8]
xor eax, eax
test edx, edx
je near ptr loc_7706a2
mov cl, byte ptr [edx]
test cl, cl
je near ptr loc_7706a2
mov esi, edx
loc_77061e:
movsx ecx, cl
cmp ecx, 077h
jg short loc_770660
je short loc_770656
sub ecx, 061h
je short loc_770656
dec ecx
je short loc_77066b
sub ecx, 5
je short loc_770675
sub ecx, 0Bh
jne short loc_77067f
loc_77063a:
xor ecx, ecx
or eax, 010000h
loc_770641:
cmp esi, edx
je short loc_77064a
cmp ecx, dword ptr [ebp - 4]
jbe short loc_77067f
loc_77064a:
inc esi
mov dword ptr [ebp - 4], ecx
mov cl, byte ptr [esi]
test cl, cl
jne short loc_77061e
jmp short loc_7706a7
loc_770656:
push 3
pop ecx
or eax, 080000h
jmp short loc_770641
loc_770660:
sub ecx, 078h
je short loc_77063a
dec ecx
je short loc_770675
dec ecx
jne short loc_77067f
loc_77066b:
push 2
pop ecx
or eax, 040000h
jmp short loc_770641
loc_770675:
xor ecx, ecx
inc ecx
or eax, 020000h
jmp short loc_770641
loc_77067f:
push edx
push offset aInvalidMaskS
push 07D3h
push dword ptr [ebp + 8]
push dword ptr [edi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
mov dword ptr [edi + 04Ch], 1
xor eax, eax
jmp short loc_7706a7
loc_7706a2:
mov eax, 0F0000h
loc_7706a7:
pop edi
pop esi
leave
ret 4
.text ends
end
