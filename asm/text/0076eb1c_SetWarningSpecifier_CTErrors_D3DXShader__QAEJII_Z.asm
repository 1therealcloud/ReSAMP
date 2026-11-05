.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Push@CTErrors@D3DXShader@@IAEJIPAI@Z:near
public ?SetWarningSpecifier@CTErrors@D3DXShader@@QAEJII@Z
public loc_76eb55
public loc_76eb68
public loc_76eb7f
.text segment byte public use32 'CODE'
?SetWarningSpecifier@CTErrors@D3DXShader@@QAEJII@Z:
push ebp
mov ebp, esp
push esi
lea eax, [ebp + 8]
push eax
push dword ptr [ebp + 8]
mov esi, ecx
call near ptr ?Push@CTErrors@D3DXShader@@IAEJIPAI@Z
test eax, eax
jl short loc_76eb7f
mov ecx, dword ptr [ebp + 0Ch]
cmp ecx, 0FFh
jne short loc_76eb55
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [esi + 01Ch]
shl ecx, 2
add edx, ecx
and dword ptr [edx], 020h
mov edx, dword ptr [esi + 01Ch]
add ecx, edx
or dword ptr [ecx], 1
jmp short loc_76eb7f
loc_76eb55:
cmp ecx, 010h
mov edx, dword ptr [ebp + 8]
jne short loc_76eb68
mov ecx, dword ptr [esi + 01Ch]
lea ecx, [ecx + edx*4]
or dword ptr [ecx], 010h
jmp short loc_76eb7f
loc_76eb68:
push edi
mov edi, dword ptr [esi + 01Ch]
shl edx, 2
add edi, edx
and dword ptr [edi], 0FFFFFFF0h
mov esi, dword ptr [esi + 01Ch]
add edx, esi
and ecx, 0Fh
or dword ptr [edx], ecx
pop edi
loc_76eb7f:
pop esi
pop ebp
ret 8
.text ends
end
