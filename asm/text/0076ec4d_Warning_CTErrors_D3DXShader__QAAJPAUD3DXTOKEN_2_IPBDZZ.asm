.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?PreformattedError@CTErrors@D3DXShader@@QAEJPBD@Z:near
extern ?Push@CTErrors@D3DXShader@@IAEJIPAI@Z:near
extern __chkstk:near
extern __snprintf:near
extern __vsnprintf:near
extern aError:byte
extern aS:byte
extern aSXU:byte
extern aU:byte
extern aWarning:byte
public ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
public loc_76ecae
public loc_76ecea
public loc_76ecf2
public loc_76ed1c
public loc_76ed2a
public loc_76ed32
public loc_76ed48
public loc_76ed4c
public loc_76ed6d
public loc_76ed71
public loc_76ed88
public loc_76eda7
public loc_76eda9
.text segment byte public use32 'CODE'
?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:
push ebp
mov ebp, esp
mov eax, 0100Ch
call near ptr __chkstk
mov ecx, dword ptr [ebp + 8]
push ebx
push esi
push edi
lea eax, [ebp - 4]
push eax
push dword ptr [ebp + 010h]
mov edi, 0FFEh
mov ebx, edi
lea esi, [ebp - 0100Ch]
mov dword ptr [ebp - 0Ch], ebx
call near ptr ?Push@CTErrors@D3DXShader@@IAEJIPAI@Z
test eax, eax
jl near ptr loc_76eda9
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr [ebp - 4]
lea edx, [eax + ecx*4]
mov ecx, dword ptr [edx]
mov eax, ecx
and eax, 0Fh
cmp eax, 0Fh
jne short loc_76ecae
mov eax, dword ptr [ebp + 8]
add eax, 8
mov dword ptr [ebp - 8], offset aError
mov dword ptr [ebp - 4], eax
jmp short loc_76ecf2
loc_76ecae:
mov ebx, dword ptr [ebp + 8]
add ebx, 0Ch
mov dword ptr [ebp - 4], ebx
mov ebx, dword ptr [ebp + 8]
mov ebx, dword ptr [ebx + 010h]
test ebx, ebx
mov dword ptr [ebp - 8], offset aWarning
je near ptr loc_76eda7
test eax, eax
je near ptr loc_76eda7
cmp ebx, eax
jb near ptr loc_76eda7
test cl, 010h
je short loc_76ecea
test cl, 020h
jne near ptr loc_76eda7
loc_76ecea:
mov ebx, dword ptr [ebp - 0Ch]
or ecx, 020h
mov dword ptr [edx], ecx
loc_76ecf2:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_76ed4c
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je short loc_76ed2a
push ecx
push offset aS
lea eax, [ebp - 0100Ch]
push edi
push eax
call near ptr __snprintf
add esp, 010h
test eax, eax
jge short loc_76ed1c
mov eax, edi
loc_76ed1c:
mov ebx, edi
lea esi, [ebp + eax*1 - 0100Ch]
sub ebx, eax
mov eax, dword ptr [ebp + 0Ch]
loc_76ed2a:
mov eax, dword ptr [eax + 014h]
test eax, eax
jne short loc_76ed32
inc eax
loc_76ed32:
push eax
push offset aU
push ebx
push esi
call near ptr __snprintf
add esp, 010h
test eax, eax
jge short loc_76ed48
mov eax, ebx
loc_76ed48:
add esi, eax
sub ebx, eax
loc_76ed4c:
cmp dword ptr [ebp + 010h], 0
je short loc_76ed71
push dword ptr [ebp + 010h]
push dword ptr [ebp - 8]
push offset aSXU
push ebx
push esi
call near ptr __snprintf
add esp, 014h
test eax, eax
jge short loc_76ed6d
mov eax, ebx
loc_76ed6d:
add esi, eax
sub ebx, eax
loc_76ed71:
lea eax, [ebp + 018h]
push eax
push dword ptr [ebp + 014h]
push ebx
push esi
call near ptr __vsnprintf
add esp, 010h
test eax, eax
jge short loc_76ed88
mov eax, ebx
loc_76ed88:
mov ecx, dword ptr [ebp + 8]
add esi, eax
mov eax, dword ptr [ebp - 4]
and byte ptr [esi + 1], 0
mov byte ptr [esi], 0Ah
inc dword ptr [eax]
lea eax, [ebp - 0100Ch]
push eax
call near ptr ?PreformattedError@CTErrors@D3DXShader@@QAEJPBD@Z
jmp short loc_76eda9
loc_76eda7:
xor eax, eax
loc_76eda9:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
