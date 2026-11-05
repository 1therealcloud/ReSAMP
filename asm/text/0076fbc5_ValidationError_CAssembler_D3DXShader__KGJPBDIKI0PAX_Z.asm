.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern aS:byte
public ?ValidationError@CAssembler@D3DXShader@@KGJPBDIKI0PAX@Z
public loc_76fbde
public loc_76fc0a
public loc_76fc2b
.text segment byte public use32 'CODE'
?ValidationError@CAssembler@D3DXShader@@KGJPBDIKI0PAX@Z:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 010h]
and eax, 0FFFFh
dec eax
je short loc_76fc0a
dec eax
je short loc_76fbde
sub eax, 3
je short loc_76fc0a
dec eax
jne short loc_76fc2b
loc_76fbde:
mov eax, dword ptr [ebp + 014h]
push esi
push dword ptr [ebp + 018h]
mov esi, dword ptr [ebp + 01Ch]
push offset aS
add eax, 01388h
push eax
push dword ptr [esi + 030h]
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
mov dword ptr [esi + 04Ch], 1
pop esi
jmp short loc_76fc2b
loc_76fc0a:
push dword ptr [ebp + 018h]
mov eax, dword ptr [ebp + 014h]
push offset aS
add eax, 01388h
push eax
mov eax, dword ptr [ebp + 01Ch]
push dword ptr [eax + 030h]
push dword ptr [eax]
call near ptr ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
loc_76fc2b:
xor eax, eax
pop ebp
ret 018h
.text ends
end
