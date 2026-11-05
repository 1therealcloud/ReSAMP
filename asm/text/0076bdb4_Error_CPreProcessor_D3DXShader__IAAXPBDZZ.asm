.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?SyntaxError@CTErrors@D3DXShader@@QAEJIPAUD3DXTOKEN@2@@Z:near
extern __vsnprintf:near
extern aInvalidPreproc:byte
extern aS:byte
extern aSyntaxError:byte
public ?Error@CPreProcessor@D3DXShader@@IAAXPBDZZ
public loc_76be10
public loc_76be23
public loc_76be5d
.text segment byte public use32 'CODE'
?Error@CPreProcessor@D3DXShader@@IAAXPBDZZ:
push ebp
mov ebp, esp
sub esp, 0100h
push ebx
mov ebx, dword ptr [ebp + 8]
cmp dword ptr [ebx + 038h], 0
mov dword ptr [ebx + 02Ch], 1
je near ptr loc_76be5d
push esi
mov esi, dword ptr [ebp + 0Ch]
push edi
push 0Dh
pop ecx
mov edi, offset aSyntaxError
xor eax, eax
repe cmpsb
pop edi
pop esi
jne short loc_76be23
cmp dword ptr [ebx + 034h], eax
je short loc_76be10
lea eax, [ebx + 060h]
cmp dword ptr [eax], 9
jne short loc_76be10
push dword ptr [ebx + 068h]
add ebx, 4
push offset aInvalidPreproc
push 05E0h
push eax
push ebx
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
jmp short loc_76be5d
loc_76be10:
lea eax, [ebx + 060h]
push eax
push 05DCh
lea ecx, [ebx + 4]
call near ptr ?SyntaxError@CTErrors@D3DXShader@@QAEJIPAUD3DXTOKEN@2@@Z
jmp short loc_76be5d
loc_76be23:
lea eax, [ebp + 010h]
push eax
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 0100h]
push 0100h
push eax
call near ptr __vsnprintf
and byte ptr [ebp - 1], 0
lea eax, [ebp - 0100h]
push eax
push offset aS
lea eax, [ebx + 060h]
push 0
push eax
add ebx, 4
push ebx
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 024h
loc_76be5d:
pop ebx
leave
ret
.text ends
end
