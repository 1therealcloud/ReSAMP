.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern __vsnprintf:near
extern aS:byte
public sub_789a10
public loc_789a51
public loc_789a54
.text segment byte public use32 'CODE'
sub_789a10:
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
je short loc_789a54
mov edx, dword ptr [eax + 4]
dec edx
dec edx
je short loc_789a51
sub edx, 0Ah
jne short loc_789a54
lea ecx, [eax + 030h]
jmp short loc_789a54
loc_789a51:
lea ecx, [eax + 010h]
loc_789a54:
lea eax, [ebp - 0100h]
push eax
mov eax, dword ptr [ebp + 8]
push offset aS
push dword ptr [ebp + 010h]
push ecx
push dword ptr [eax + 02Ch]
call near ptr ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
xor eax, eax
leave
ret
.text ends
end
