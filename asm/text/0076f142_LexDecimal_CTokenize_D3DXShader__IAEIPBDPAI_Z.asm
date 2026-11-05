.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern _isdigit:near
extern aDecimalValueTr:byte
public ?LexDecimal@CTokenize@D3DXShader@@IAEIPBDPAI@Z
public loc_76f171
public loc_76f18e
public loc_76f1a5
public loc_76f1ab
public loc_76f1b4
public loc_76f1d4
public loc_76f1db
public loc_76f1dd
.text segment byte public use32 'CODE'
?LexDecimal@CTokenize@D3DXShader@@IAEIPBDPAI@Z:
push ebp
mov ebp, esp
push ecx
push ebx
mov ebx, dword ptr [ebp + 8]
push edi
mov edi, ecx
cmp ebx, dword ptr [edi + 4]
jae near ptr loc_76f1db
movsx eax, byte ptr [ebx]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_76f1db
push esi
xor esi, esi
mov eax, ebx
cmp eax, dword ptr [edi + 4]
mov dword ptr [ebp - 4], esi
jae short loc_76f1ab
loc_76f171:
movsx eax, byte ptr [ebx]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_76f1ab
cmp esi, 019999999h
jbe short loc_76f18e
mov dword ptr [ebp - 4], 1
loc_76f18e:
movsx ecx, byte ptr [ebx]
lea eax, [esi + esi*4]
shl eax, 1
lea esi, [ecx + eax*1 - 030h]
cmp esi, eax
jae short loc_76f1a5
mov dword ptr [ebp - 4], 1
loc_76f1a5:
inc ebx
cmp ebx, dword ptr [edi + 4]
jb short loc_76f171
loc_76f1ab:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_76f1b4
mov dword ptr [eax], esi
loc_76f1b4:
cmp dword ptr [ebp - 4], 0
pop esi
je short loc_76f1d4
push offset aDecimalValueTr
push 03ECh
lea eax, [edi + 8]
push eax
push dword ptr [edi + 030h]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_76f1d4:
mov eax, ebx
sub eax, dword ptr [ebp + 8]
jmp short loc_76f1dd
loc_76f1db:
xor eax, eax
loc_76f1dd:
pop edi
pop ebx
leave
ret 8
.text ends
end
