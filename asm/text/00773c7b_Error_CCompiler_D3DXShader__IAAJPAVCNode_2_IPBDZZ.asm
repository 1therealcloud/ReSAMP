.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern __vsnprintf:near
extern aS:byte
public ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
public loc_773cbd
public loc_773cc3
.text segment byte public use32 'CODE'
?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:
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
mov ecx, dword ptr [ebp + 0Ch]
xor eax, eax
add esp, 010h
cmp ecx, eax
mov byte ptr [ebp - 1], al
je short loc_773cc3
mov edx, dword ptr [ecx + 4]
cmp edx, 5
je short loc_773cbd
cmp edx, 0Ch
jne short loc_773cc3
lea eax, [ecx + 030h]
jmp short loc_773cc3
loc_773cbd:
mov eax, dword ptr [ecx + 014h]
add eax, 010h
loc_773cc3:
push esi
mov esi, dword ptr [ebp + 8]
lea ecx, [ebp - 0100h]
push ecx
push offset aS
push dword ptr [ebp + 010h]
push eax
mov eax, dword ptr [esi]
add eax, 4
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
mov dword ptr [esi + 034h], 1
xor eax, eax
pop esi
leave
ret
.text ends
end
