.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern __vsnprintf:near
extern aS:byte
public sub_7899a1
public loc_7899e2
public loc_7899e5
.text segment byte public use32 'CODE'
sub_7899a1:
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
je short loc_7899e5
mov edx, dword ptr [eax + 4]
dec edx
dec edx
je short loc_7899e2
sub edx, 0Ah
jne short loc_7899e5
lea ecx, [eax + 030h]
jmp short loc_7899e5
loc_7899e2:
lea ecx, [eax + 010h]
loc_7899e5:
push esi
mov esi, dword ptr [ebp + 8]
lea eax, [ebp - 0100h]
push eax
push offset aS
push dword ptr [ebp + 010h]
push ecx
push dword ptr [esi + 02Ch]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
mov dword ptr [esi + 038h], 1
xor eax, eax
pop esi
leave
ret
.text ends
end
