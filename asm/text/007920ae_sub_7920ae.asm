.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern __snprintf:near
extern __vsnprintf:near
extern aEndOfFile:byte
extern aEndOfLine:byte
extern aFloatConstant:byte
extern aIntegerConst_0:byte
extern aS:byte
extern aStringConstant:byte
extern aSyntaxError:byte
extern aSyntaxErrorU_0:byte
extern aToken:byte
extern aTokenS:byte
extern aVersionToken:byte
public sub_7920ae
public loc_79210f
public loc_792144
public loc_79214b
public loc_792151
public loc_792158
public loc_79215b
public loc_792176
public loc_792182
public loc_792189
public loc_792190
public loc_792197
public loc_79219c
public loc_7921b0
public loc_7921d1
.text segment byte public use32 'CODE'
sub_7920ae:
push ebp
mov ebp, esp
sub esp, 0100h
push esi
mov esi, dword ptr [ebp + 0Ch]
push edi
push 0Dh
mov edi, offset aSyntaxError
pop ecx
xor eax, eax
repe cmpsb
je short loc_79210f
lea eax, [ebp + 010h]
push eax
push dword ptr [ebp + 0Ch]
lea eax, [ebp - 0100h]
push 0100h
push eax
call near ptr __vsnprintf
mov esi, dword ptr [ebp + 8]
and byte ptr [ebp - 1], 0
lea eax, [ebp - 0100h]
push eax
push offset aS
push 0
lea eax, [esi + 020h]
push eax
mov eax, dword ptr [esi + 4]
add eax, 4
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 024h
jmp near ptr loc_7921d1
loc_79210f:
mov esi, dword ptr [ebp + 8]
cmp dword ptr [esi + 040h], 0
jne near ptr loc_7921d1
lea edi, [esi + 020h]
mov eax, dword ptr [edi]
cmp eax, 9
jg short loc_792176
je short loc_792158
test eax, eax
je short loc_792151
cmp eax, 1
je short loc_79214b
jle short loc_792182
cmp eax, 4
jle short loc_792144
cmp eax, 8
jg short loc_792182
push offset aFloatConstant
jmp short loc_79219c
loc_792144:
push offset aIntegerConst_0
jmp short loc_79219c
loc_79214b:
lea eax, [esi + 028h]
push eax
jmp short loc_79215b
loc_792151:
push offset aVersionToken
jmp short loc_79219c
loc_792158:
push dword ptr [esi + 028h]
loc_79215b:
push offset aTokenS
lea eax, [ebp - 0100h]
push 0100h
push eax
call near ptr __snprintf
add esp, 010h
jmp short loc_7921b0
loc_792176:
sub eax, 0Ah
je short loc_792197
dec eax
dec eax
je short loc_792190
dec eax
je short loc_792189
loc_792182:
push offset aToken
jmp short loc_79219c
loc_792189:
push offset aEndOfFile
jmp short loc_79219c
loc_792190:
push offset aEndOfLine
jmp short loc_79219c
loc_792197:
push offset aStringConstant
loc_79219c:
lea eax, [ebp - 0100h]
push 0100h
push eax
call near ptr __snprintf
add esp, 0Ch
loc_7921b0:
lea eax, [ebp - 0100h]
push eax
mov eax, dword ptr [esi + 4]
push offset aSyntaxErrorU_0
push 0BB8h
add eax, 4
push edi
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
loc_7921d1:
pop edi
mov dword ptr [esi + 040h], 1
pop esi
leave
ret
.text ends
end
