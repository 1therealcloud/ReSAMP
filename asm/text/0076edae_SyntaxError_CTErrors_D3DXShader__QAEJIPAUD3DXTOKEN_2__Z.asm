.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern __snprintf:near
extern aEndOfFile:byte
extern aEndOfLine:byte
extern aFloatG:byte
extern aFloatGf:byte
extern aFloatGh:byte
extern aFloatGl:byte
extern aIntegerDl:byte
extern aIntegerU:byte
extern aIntegerUul:byte
extern aStringConstant:byte
extern aSyntaxErrorUne:byte
extern aToken:byte
extern aTokenS:byte
extern aVersionToken:byte
public ?SyntaxError@CTErrors@D3DXShader@@QAEJIPAUD3DXTOKEN@2@@Z
public loc_76edd0
public loc_76edda
public loc_76ede0
public loc_76edea
public loc_76edf4
public loc_76edfe
public loc_76ee0d
public loc_76ee1c
public loc_76ee2b
public loc_76ee38
public loc_76ee4e
public loc_76ee51
public loc_76ee56
public loc_76ee6c
public loc_76ee73
public loc_76ee7a
public loc_76ee81
public loc_76ee86
public loc_76ee9a
public loc_76eeb9
.text segment byte public use32 'CODE'
?SyntaxError@CTErrors@D3DXShader@@QAEJIPAUD3DXTOKEN@2@@Z:
push ebp
mov ebp, esp
sub esp, 0100h
push esi
mov esi, dword ptr [ebp + 0Ch]
mov eax, dword ptr [esi]
cmp eax, 0Dh
push edi
mov edi, ecx
db 0Fh,087h,0B8h,00h,00h,00h ; ja 0x76ee81
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x76eeb9]
dd offset loc_76eeb9
loc_76edd0:
push offset aVersionToken
jmp near ptr loc_76ee86
loc_76edda:
lea eax, [esi + 8]
push eax
jmp short loc_76ee51
loc_76ede0:
push dword ptr [esi + 8]
push offset aIntegerU
jmp short loc_76ee56
loc_76edea:
push dword ptr [esi + 8]
push offset aIntegerDl
jmp short loc_76ee56
loc_76edf4:
push dword ptr [esi + 8]
push offset aIntegerUul
jmp short loc_76ee56
loc_76edfe:
fld qword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push offset aFloatG
jmp short loc_76ee38
loc_76ee0d:
fld qword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push offset aFloatGh
jmp short loc_76ee38
loc_76ee1c:
fld qword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push offset aFloatGf
jmp short loc_76ee38
loc_76ee2b:
fld qword ptr [esi + 8]
push ecx
push ecx
fstp qword ptr [esp]
push offset aFloatGl
loc_76ee38:
lea eax, [ebp - 0100h]
push 0100h
push eax
call near ptr __snprintf
add esp, 014h
jmp short loc_76ee9a
loc_76ee4e:
push dword ptr [esi + 8]
loc_76ee51:
push offset aTokenS
loc_76ee56:
lea eax, [ebp - 0100h]
push 0100h
push eax
call near ptr __snprintf
add esp, 010h
jmp short loc_76ee9a
loc_76ee6c:
push offset aStringConstant
jmp short loc_76ee86
loc_76ee73:
push offset aEndOfLine
jmp short loc_76ee86
loc_76ee7a:
push offset aEndOfFile
jmp short loc_76ee86
loc_76ee81:
push offset aToken
loc_76ee86:
lea eax, [ebp - 0100h]
push 0100h
push eax
call near ptr __snprintf
add esp, 0Ch
loc_76ee9a:
lea eax, [ebp - 0100h]
push eax
push offset aSyntaxErrorUne
push dword ptr [ebp + 8]
push esi
push edi
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
pop edi
pop esi
leave
ret 8
loc_76eeb9:
dd offset loc_76edd0
dd offset loc_76edda
dd offset loc_76ede0
dd offset loc_76edea
dd offset loc_76edf4
dd offset loc_76edfe
dd offset loc_76ee0d
dd offset loc_76ee1c
dd offset loc_76ee2b
dd offset loc_76ee4e
dd offset loc_76ee6c
dd offset loc_76ee81
dd offset loc_76ee73
dd offset loc_76ee7a
.text ends
end
