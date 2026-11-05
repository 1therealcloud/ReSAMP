.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_GCPPBlock@D3DXShader@@QAEPAXI@Z:near
extern ?GetToken@CPreProcessor@D3DXShader@@QAEJPAUD3DXTOKEN@2@@Z:near
public ?End@CPreProcessor@D3DXShader@@QAEJXZ
public loc_76e34c
public loc_76e352
public loc_76e363
public loc_76e382
public loc_76e385
public loc_76e38d
.text segment byte public use32 'CODE'
?End@CPreProcessor@D3DXShader@@QAEJXZ:
push ebp
mov ebp, esp
sub esp, 020h
push esi
mov esi, ecx
cmp dword ptr [esi + 048h], 0
jne short loc_76e352
mov eax, 08876086Ch
jmp short loc_76e38d
loc_76e34c:
cmp dword ptr [ebp - 020h], 0Dh
je short loc_76e363
loc_76e352:
lea eax, [ebp - 020h]
mov ecx, esi
push eax
call near ptr ?GetToken@CPreProcessor@D3DXShader@@QAEJPAUD3DXTOKEN@2@@Z
test eax, eax
jge short loc_76e34c
jmp short loc_76e38d
loc_76e363:
mov ecx, dword ptr [esi + 048h]
mov eax, dword ptr [ecx + 4]
mov dword ptr [esi + 048h], eax
and dword ptr [ecx + 4], 0
push 1
call near ptr ??_GCPPBlock@D3DXShader@@QAEPAXI@Z
mov eax, dword ptr [esi + 048h]
test eax, eax
je short loc_76e382
mov eax, dword ptr [eax]
jmp short loc_76e385
loc_76e382:
xor eax, eax
inc eax
loc_76e385:
mov dword ptr [esi + 080h], eax
xor eax, eax
loc_76e38d:
pop esi
leave
ret
.text ends
end
