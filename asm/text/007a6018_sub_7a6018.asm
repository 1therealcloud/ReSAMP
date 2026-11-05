.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aColorDMustBeAF:byte
extern aColorOutputsMu:byte
extern aDepthMustBeASc:byte
extern aPixelShaderMus:byte
extern sub_7899a1:near
public sub_7a6018
public loc_7a605f
public loc_7a60c0
public loc_7a60dc
public loc_7a6108
public loc_7a6114
public loc_7a611e
public loc_7a6128
public loc_7a6131
public loc_7a613f
public loc_7a6173
public loc_7a617a
public loc_7a61a2
public loc_7a61b3
public loc_7a61d7
.text segment byte public use32 'CODE'
sub_7a6018:
push ebp
mov ebp, esp
sub esp, 05Ch
push ebx
push esi
push edi
mov esi, ecx
xor eax, eax
push 010h
pop ecx
lea edi, [ebp - 05Ch]
rep stosd
lea edi, [ebp - 01Ch]
stosd
stosd
stosd
stosd
xor eax, eax
lea edi, [esi + 012Ch]
stosd
stosd
push 8
xor eax, eax
pop ecx
lea edi, [esi + 010Ch]
rep stosd
xor ebx, ebx
xor edi, edi
inc edi
cmp dword ptr [esi + 8], ebx
mov dword ptr [ebp - 4], ebx
mov dword ptr [ebp - 8], ebx
jbe near ptr loc_7a6128
loc_7a605f:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ebx*4]
mov ecx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
mov ecx, dword ptr [ecx + 4]
test cl, 010h
je short loc_7a60dc
mov ecx, dword ptr [eax + 050h]
movzx edx, byte ptr [eax + 051h]
and ecx, 0FFh
dec ecx
je short loc_7a60c0
dec ecx
jne near ptr loc_7a611e
test edx, edx
jne near ptr loc_7a611e
cmp dword ptr [eax + 0Ch], edx
je near ptr loc_7a611e
cmp dword ptr [ebp - 8], edx
jne short loc_7a611e
push offset aDepthMustBeASc
push 011B0h
push dword ptr [eax + 044h]
push esi
call near ptr sub_7899a1
add esp, 010h
mov dword ptr [ebp - 8], edi
mov dword ptr [ebp - 4], edi
jmp short loc_7a611e
loc_7a60c0:
cmp edx, 4
jae short loc_7a611e
mov ecx, edx
mov edx, dword ptr [eax + 0Ch]
mov eax, dword ptr [eax + 044h]
shl ecx, 2
add edx, ecx
mov dword ptr [ebp + edx*4 - 05Ch], edi
mov dword ptr [ebp + ecx*1 - 01Ch], eax
jmp short loc_7a611e
loc_7a60dc:
test cl, 8
je short loc_7a611e
test ch, 1
jne short loc_7a611e
mov edx, dword ptr [eax + 050h]
movzx ecx, byte ptr [eax + 051h]
and edx, 0FFh
dec edx
je short loc_7a6108
dec edx
dec edx
jne short loc_7a611e
cmp ecx, 8
jae short loc_7a611e
lea ecx, [esi + ecx*4 + 010Ch]
jmp short loc_7a6114
loc_7a6108:
cmp ecx, 2
jae short loc_7a611e
lea ecx, [esi + ecx*4 + 012Ch]
loc_7a6114:
mov eax, dword ptr [eax + 0Ch]
inc eax
cmp dword ptr [ecx], eax
jae short loc_7a611e
mov dword ptr [ecx], eax
loc_7a611e:
inc ebx
cmp ebx, dword ptr [esi + 8]
jb near ptr loc_7a605f
loc_7a6128:
and dword ptr [ebp - 8], 0
mov dword ptr [ebp - 0Ch], edi
xor edi, edi
loc_7a6131:
mov eax, edi
xor ecx, ecx
shl eax, 4
push 4
lea eax, [ebp + eax*1 - 05Ch]
pop edx
loc_7a613f:
xor ebx, ebx
cmp dword ptr [eax], ebx
setne bl
add eax, 4
add ecx, ebx
dec edx
jne short loc_7a613f
test ecx, ecx
jne short loc_7a61b3
test edi, edi
jne short loc_7a6173
push offset aPixelShaderMus
push 011B2h
push dword ptr [ebp - 01Ch]
push esi
call near ptr sub_7899a1
add esp, 010h
mov dword ptr [ebp - 4], 1
loc_7a6173:
mov dword ptr [ebp - 8], 1
loc_7a617a:
inc edi
cmp edi, 4
jb short loc_7a6131
cmp dword ptr [ebp - 0Ch], 0
jne short loc_7a61a2
push offset aColorOutputsMu
push 011BAh
push 0
push esi
call near ptr sub_7899a1
add esp, 010h
mov dword ptr [ebp - 4], 1
loc_7a61a2:
mov eax, dword ptr [ebp - 4]
neg eax
pop edi
sbb eax, eax
pop esi
and eax, 080004005h
pop ebx
leave
ret
loc_7a61b3:
cmp ecx, 4
je short loc_7a61d7
push edi
push offset aColorDMustBeAF
push 011B1h
push dword ptr [ebp + edi*4 - 01Ch]
push esi
call near ptr sub_7899a1
add esp, 014h
mov dword ptr [ebp - 4], 1
loc_7a61d7:
cmp dword ptr [ebp - 8], 0
je short loc_7a617a
and dword ptr [ebp - 0Ch], 0
jmp short loc_7a617a
.text ends
end
