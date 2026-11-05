.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?LexStringChar@CTokenize@D3DXShader@@IAEIPBDPAI@Z:near
extern aStringContin_0:byte
extern aStringContinue:byte
public ?LexString@CTokenize@D3DXShader@@IAEIPBDPAPBD@Z
public loc_76f4dc
public loc_76f4f2
public loc_76f4fa
public loc_76f50f
public loc_76f510
public loc_76f514
public loc_76f526
public loc_76f535
public loc_76f544
public loc_76f56d
public loc_76f570
public loc_76f58d
public loc_76f595
public loc_76f597
.text segment byte public use32 'CODE'
?LexString@CTokenize@D3DXShader@@IAEIPBDPAPBD@Z:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 8]
push ebx
push esi
push edi
mov edi, ecx
mov edx, dword ptr [edi + 4]
cmp eax, edx
jae near ptr loc_76f595
mov cl, byte ptr [eax]
cmp cl, 022h
jne short loc_76f4dc
jmp short loc_76f4f2
loc_76f4dc:
cmp cl, 03Ch
jne near ptr loc_76f595
test byte ptr [edi + 028h], 8
je near ptr loc_76f595
add cl, 2
loc_76f4f2:
lea esi, [eax + 1]
mov dword ptr [ebp - 8], esi
jmp short loc_76f510
loc_76f4fa:
mov al, byte ptr [esi]
db 03Ah,0C8h ; cmp cl, al
je short loc_76f514
cmp al, 0Ah
je short loc_76f514
cmp al, 05Ch
jne short loc_76f50f
test byte ptr [edi + 028h], 4
jne short loc_76f50f
inc esi
loc_76f50f:
inc esi
loc_76f510:
cmp esi, edx
jb short loc_76f4fa
loc_76f514:
cmp esi, edx
jb short loc_76f526
push offset aStringContinue
mov esi, edx
push 03EEh
jmp short loc_76f535
loc_76f526:
cmp byte ptr [esi], 0Ah
jne short loc_76f544
push offset aStringContin_0
push 03EDh
loc_76f535:
lea eax, [edi + 8]
push eax
push dword ptr [edi + 030h]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_76f544:
mov ecx, dword ptr [edi + 02Ch]
mov ebx, esi
sub ebx, dword ptr [ebp + 8]
mov dword ptr [ebp - 4], esi
push ebx
call near ptr ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z
mov esi, eax
test esi, esi
je short loc_76f595
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], esi
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [ebp - 4]
mov dword ptr [ebp + 8], eax
jae short loc_76f58d
jmp short loc_76f570
loc_76f56d:
mov eax, dword ptr [ebp + 8]
loc_76f570:
lea ecx, [ebp + 0Ch]
push ecx
push eax
mov ecx, edi
call near ptr ?LexStringChar@CTokenize@D3DXShader@@IAEIPBDPAI@Z
add dword ptr [ebp + 8], eax
mov al, byte ptr [ebp + 0Ch]
mov byte ptr [esi], al
mov eax, dword ptr [ebp + 8]
inc esi
cmp eax, dword ptr [ebp - 4]
jb short loc_76f56d
loc_76f58d:
and byte ptr [esi], 0
lea eax, [ebx + 1]
jmp short loc_76f597
loc_76f595:
xor eax, eax
loc_76f597:
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
