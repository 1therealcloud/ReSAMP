.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?SyntaxError@CTErrors@D3DXShader@@QAEJIPAUD3DXTOKEN@2@@Z:near
extern __chkstk:near
extern __vsnprintf:near
extern aInvalidInstruc:byte
extern aS:byte
extern aSIsNotAValidIn:byte
extern aSyntaxError:byte
public ?Error@CAssembler@D3DXShader@@IAAXPBDZZ
public loc_76fb65
public loc_76fb85
public loc_76fbc0
.text segment byte public use32 'CODE'
?Error@CAssembler@D3DXShader@@IAAXPBDZZ:
push ebp
mov ebp, esp
mov eax, 01000h
call near ptr __chkstk
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
mov esi, dword ptr [ebp + 0Ch]
push edi
push 0Dh
mov edi, offset aSyntaxError
pop ecx
xor eax, eax
mov dword ptr [ebx + 04Ch], 1
repe cmpsb
jne short loc_76fb85
mov ecx, dword ptr [ebx]
lea esi, [ebx + 010h]
push esi
push 07D0h
call near ptr ?SyntaxError@CTErrors@D3DXShader@@QAEJIPAUD3DXTOKEN@2@@Z
cmp dword ptr [esi], 9
jne short loc_76fbc0
mov eax, 07E7h
cmp dword ptr [ebx + 054h], eax
jne short loc_76fb65
push dword ptr [ebx + 018h]
push offset aSIsNotAValidIn
push eax
push esi
push dword ptr [ebx]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
loc_76fb65:
mov eax, 07E8h
cmp dword ptr [ebx + 054h], eax
jne short loc_76fbc0
push dword ptr [ebx + 018h]
push offset aInvalidInstruc
push eax
push esi
push dword ptr [ebx]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
jmp short loc_76fbc0
loc_76fb85:
lea eax, [ebp + 010h]
push eax
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 01000h]
push 01000h
push eax
call near ptr __vsnprintf
and byte ptr [ebp - 0F01h], 0
lea eax, [ebp - 01000h]
push eax
push offset aS
push 0
lea eax, [ebx + 010h]
push eax
push dword ptr [ebx]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 024h
loc_76fbc0:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
