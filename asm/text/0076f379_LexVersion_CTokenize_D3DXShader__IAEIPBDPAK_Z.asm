.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?LexDecimal@CTokenize@D3DXShader@@IAEIPBDPAI@Z:near
extern ?LexIdentifier@CTokenize@D3DXShader@@IAEIPBDPAPBD@Z:near
extern _D3DXGetTargetDescByName@12:near
extern _isalpha:near
public ?LexVersion@CTokenize@D3DXShader@@IAEIPBDPAK@Z
public loc_76f38f
public loc_76f428
public loc_76f473
public loc_76f475
public loc_76f477
.text segment byte public use32 'CODE'
?LexVersion@CTokenize@D3DXShader@@IAEIPBDPAK@Z:
push ebp
mov ebp, esp
sub esp, 02Ch
push ebx
mov ebx, ecx
test byte ptr [ebx + 028h], 2
jne short loc_76f38f
xor eax, eax
jmp near ptr loc_76f477
loc_76f38f:
push esi
mov esi, dword ptr [ebp + 8]
push edi
lea edi, [esi + 1]
cmp edi, dword ptr [ebx + 4]
jae near ptr loc_76f473
movsx eax, byte ptr [esi]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
je near ptr loc_76f473
movsx eax, byte ptr [edi]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
je near ptr loc_76f473
lea edi, [esi + 2]
cmp edi, dword ptr [ebx + 4]
jae near ptr loc_76f473
cmp byte ptr [edi], 02Eh
jne near ptr loc_76f473
lea eax, [ebp + 8]
push eax
inc edi
push edi
mov ecx, ebx
call near ptr ?LexDecimal@CTokenize@D3DXShader@@IAEIPBDPAI@Z
test eax, eax
je near ptr loc_76f473
cmp dword ptr [ebp + 8], 0FFh
ja short loc_76f473
add edi, eax
cmp edi, dword ptr [ebx + 4]
jae short loc_76f473
cmp byte ptr [edi], 02Eh
jne short loc_76f473
lea eax, [ebp + 8]
push eax
inc edi
push edi
mov ecx, ebx
call near ptr ?LexDecimal@CTokenize@D3DXShader@@IAEIPBDPAI@Z
test eax, eax
jne short loc_76f428
lea eax, [ebp + 8]
push eax
push edi
mov ecx, ebx
call near ptr ?LexIdentifier@CTokenize@D3DXShader@@IAEIPBDPAPBD@Z
test eax, eax
je short loc_76f473
and dword ptr [ebp + 8], 0
loc_76f428:
cmp dword ptr [ebp + 8], 0FFh
ja short loc_76f473
add edi, eax
mov ebx, edi
sub ebx, esi
cmp ebx, 020h
jae short loc_76f473
mov ecx, ebx
mov eax, ecx
shr ecx, 2
lea edi, [ebp - 02Ch]
rep movsd
mov ecx, eax
lea eax, [ebp - 0Ch]
push eax
and ecx, 3
push 1
lea eax, [ebp - 02Ch]
rep movsb
and byte ptr [ebp + ebx*1 - 02Ch], 0
push eax
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jl short loc_76f473
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 8]
mov dword ptr [eax], ecx
mov eax, ebx
jmp short loc_76f475
loc_76f473:
xor eax, eax
loc_76f475:
pop edi
pop esi
loc_76f477:
pop ebx
leave
ret 8
.text ends
end
