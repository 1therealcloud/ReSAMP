.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aAccessingTextu:byte
extern aCannotAccessTe:byte
extern aDepthMustBeASc:byte
extern aPixelShaderMus:byte
extern aRelativeAddr_1:byte
extern sub_7899a1:near
public sub_7a377b
public loc_7a37c0
public loc_7a37fe
public loc_7a3801
public loc_7a385a
public loc_7a386d
public loc_7a3898
public loc_7a38a4
public loc_7a38b0
public loc_7a38bf
public loc_7a38c0
public loc_7a38c4
public loc_7a38f7
public loc_7a38ff
public loc_7a390f
public loc_7a393f
public loc_7a3954
public loc_7a395b
.text segment byte public use32 'CODE'
sub_7a377b:
push ebp
mov ebp, esp
sub esp, 024h
push esi
push edi
xor eax, eax
lea edi, [ebp - 024h]
stosd
stosd
stosd
stosd
mov esi, ecx
xor eax, eax
lea edi, [esi + 012Ch]
stosd
xor edx, edx
stosd
push 8
xor eax, eax
lea edi, [esi + 010Ch]
pop ecx
rep stosd
cmp dword ptr [esi + 8], edx
mov dword ptr [ebp - 4], edx
mov dword ptr [ebp - 0Ch], edx
mov dword ptr [ebp - 010h], edx
mov dword ptr [ebp - 014h], edx
mov dword ptr [ebp - 8], edx
jbe near ptr loc_7a38c0
push ebx
loc_7a37c0:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [ebp - 8]
mov edi, dword ptr [eax + ecx*4]
cmp dword ptr [edi + 4], -1
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi + 010h]
mov ebx, dword ptr [ecx + eax*4]
je short loc_7a37fe
cmp dword ptr [ebp - 0Ch], 0
jne short loc_7a37fe
push offset aRelativeAddr_1
push 0119Fh
push dword ptr [edi + 044h]
push esi
call near ptr sub_7899a1
xor edx, edx
add esp, 010h
inc edx
mov dword ptr [ebp - 0Ch], edx
mov dword ptr [ebp - 4], edx
jmp short loc_7a3801
loc_7a37fe:
xor edx, edx
inc edx
loc_7a3801:
mov eax, dword ptr [ebx + 4]
test al, 010h
je short loc_7a386d
movzx ecx, byte ptr [edi + 051h]
cmp ecx, 3
ja near ptr loc_7a38bf
mov eax, dword ptr [edi + 050h]
and eax, 0FFh
dec eax
je short loc_7a385a
dec eax
jne near ptr loc_7a38b0
test ecx, ecx
jne near ptr loc_7a38b0
cmp dword ptr [edi + 0Ch], ecx
je short loc_7a38b0
cmp dword ptr [ebp - 010h], ecx
jne short loc_7a38b0
push offset aDepthMustBeASc
push 011B0h
push dword ptr [edi + 044h]
push esi
call near ptr sub_7899a1
xor eax, eax
add esp, 010h
inc eax
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 4], eax
jmp short loc_7a38b0
loc_7a385a:
test ecx, ecx
jne short loc_7a38b0
mov eax, dword ptr [edi + 0Ch]
mov dword ptr [ebp + eax*4 - 024h], edx
mov eax, dword ptr [edi + 044h]
mov dword ptr [ebp - 014h], eax
jmp short loc_7a38b0
loc_7a386d:
test al, 8
je short loc_7a38b0
test ah, 1
jne short loc_7a38b0
mov ecx, dword ptr [edi + 050h]
movzx eax, byte ptr [edi + 051h]
and ecx, 0FFh
dec ecx
je short loc_7a3898
dec ecx
dec ecx
jne short loc_7a38b0
cmp eax, 8
jae short loc_7a38b0
lea eax, [esi + eax*4 + 010Ch]
jmp short loc_7a38a4
loc_7a3898:
cmp eax, 2
jae short loc_7a38b0
lea eax, [esi + eax*4 + 012Ch]
loc_7a38a4:
mov edi, dword ptr [edi + 0Ch]
lea ecx, [edi + 1]
cmp dword ptr [eax], ecx
jae short loc_7a38b0
mov dword ptr [eax], ecx
loc_7a38b0:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [esi + 8]
jb near ptr loc_7a37c0
loc_7a38bf:
pop ebx
loc_7a38c0:
xor ecx, ecx
xor eax, eax
loc_7a38c4:
xor edx, edx
cmp dword ptr [ebp + eax*4 - 024h], edx
setne dl
add ecx, edx
inc eax
cmp eax, 4
jb short loc_7a38c4
cmp ecx, 4
je short loc_7a38f7
push offset aPixelShaderMus
push 011B2h
push dword ptr [ebp - 014h]
push esi
call near ptr sub_7899a1
add esp, 010h
mov dword ptr [ebp - 4], 1
loc_7a38f7:
xor ecx, ecx
lea eax, [esi + 010Ch]
loc_7a38ff:
cmp dword ptr [eax], 3
ja short loc_7a390f
inc ecx
add eax, 4
cmp ecx, 8
jb short loc_7a38ff
jmp short loc_7a395b
loc_7a390f:
mov eax, dword ptr [esi + 030h]
mov ecx, eax
and ecx, 0FFFFh
cmp ecx, 0104h
je short loc_7a393f
and eax, 0FFh
push eax
push offset aCannotAccessTe
push 011A0h
push 0
push esi
call near ptr sub_7899a1
add esp, 014h
jmp short loc_7a3954
loc_7a393f:
push offset aAccessingTextu
push 011A0h
push 0
push esi
call near ptr sub_7899a1
add esp, 010h
loc_7a3954:
mov dword ptr [ebp - 4], 1
loc_7a395b:
mov eax, dword ptr [ebp - 4]
neg eax
sbb eax, eax
pop edi
and eax, 080004005h
pop esi
leave
ret
.text ends
end
