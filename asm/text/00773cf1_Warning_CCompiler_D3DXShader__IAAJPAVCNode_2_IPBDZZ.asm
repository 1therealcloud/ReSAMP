.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern __vsnprintf:near
extern aS:byte
public ?Warning@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
public loc_773d2a
.text segment byte public use32 'CODE'
?Warning@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:
push ebp
mov ebp, esp
sub esp, 0100h
lea eax, [ebp + 018h]
push eax
push dword ptr [ebp + 014h]
lea eax, [ebp - 0100h]
push 0100h
push eax
call near ptr __vsnprintf
mov eax, dword ptr [ebp + 0Ch]
xor ecx, ecx
add esp, 010h
cmp eax, ecx
mov byte ptr [ebp - 1], cl
je short loc_773d2a
cmp dword ptr [eax + 4], 0Ch
jne short loc_773d2a
lea ecx, [eax + 030h]
loc_773d2a:
lea eax, [ebp - 0100h]
push eax
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
push offset aS
push dword ptr [ebp + 010h]
add eax, 4
push ecx
push eax
call near ptr ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
xor eax, eax
leave
ret
.text ends
end
