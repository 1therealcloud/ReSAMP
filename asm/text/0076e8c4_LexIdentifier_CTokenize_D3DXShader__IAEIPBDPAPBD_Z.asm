.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z:near
extern _isalnum:near
extern _isalpha:near
public ?LexIdentifier@CTokenize@D3DXShader@@IAEIPBDPAPBD@Z
public loc_76e8e5
public loc_76e8ea
public loc_76e8fd
public loc_76e8fe
public loc_76e903
public loc_76e93b
public loc_76e93d
.text segment byte public use32 'CODE'
?LexIdentifier@CTokenize@D3DXShader@@IAEIPBDPAPBD@Z:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
cmp ebx, dword ptr [esi + 4]
push edi
jae short loc_76e93b
movsx eax, byte ptr [ebx]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
jne short loc_76e8e5
cmp byte ptr [ebx], 05Fh
jne short loc_76e93b
loc_76e8e5:
lea edi, [ebx + 1]
jmp short loc_76e8fe
loc_76e8ea:
movsx eax, byte ptr [edi]
push eax
call near ptr _isalnum
test eax, eax
pop ecx
jne short loc_76e8fd
cmp byte ptr [edi], 05Fh
jne short loc_76e903
loc_76e8fd:
inc edi
loc_76e8fe:
cmp edi, dword ptr [esi + 4]
jb short loc_76e8ea
loc_76e903:
mov ecx, dword ptr [esi + 02Ch]
sub edi, ebx
mov ebx, edi
lea eax, [ebx + 1]
push eax
call near ptr ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z
test eax, eax
je short loc_76e93b
mov esi, dword ptr [esp + 010h]
mov ecx, ebx
mov edx, ecx
shr ecx, 2
mov edi, eax
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
and byte ptr [eax + ebx*1], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [ecx], eax
mov eax, ebx
jmp short loc_76e93d
loc_76e93b:
xor eax, eax
loc_76e93d:
pop edi
pop esi
pop ebx
ret 8
.text ends
end
