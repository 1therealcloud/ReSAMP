.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern __vsnprintf:near
extern aS:byte
public sub_79227b
.text segment byte public use32 'CODE'
sub_79227b:
push ebp
mov ebp, esp
sub esp, 0100h
push esi
lea eax, [ebp + 018h]
push eax
push dword ptr [ebp + 014h]
lea eax, [ebp - 0100h]
push 0100h
push eax
call near ptr __vsnprintf
mov esi, dword ptr [ebp + 8]
and byte ptr [ebp - 1], 0
lea eax, [ebp - 0100h]
push eax
mov eax, dword ptr [esi + 4]
push offset aS
push dword ptr [ebp + 010h]
add eax, 4
push dword ptr [ebp + 0Ch]
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 024h
xor eax, eax
inc eax
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], eax
pop esi
leave
ret
.text ends
end
