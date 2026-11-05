.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern __vsnprintf:near
extern aS:byte
public sub_792230
.text segment byte public use32 'CODE'
sub_792230:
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
and byte ptr [ebp - 1], 0
lea eax, [ebp - 0100h]
push eax
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 4]
push offset aS
push dword ptr [ebp + 010h]
add eax, 4
push dword ptr [ebp + 0Ch]
push eax
call near ptr ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 024h
leave
ret
.text ends
end
