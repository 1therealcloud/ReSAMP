.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErr_20:byte
extern aMaximumConstan:byte
extern aMaximumSampler:byte
extern aMaximumTempReg:byte
extern aTargetDoesNotS:byte
extern sub_7899a1:near
public sub_7aface
public loc_7afb00
public loc_7afb1b
public loc_7afb4a
public loc_7afb6c
public loc_7afb70
public loc_7afb8c
public loc_7afb97
public loc_7afba0
public loc_7afba3
public loc_7afbad
public loc_7afbba
public loc_7afbc3
public loc_7afbe0
public loc_7afbe5
public loc_7afbfe
public loc_7afc0d
public loc_7afc1c
public loc_7afc2b
public loc_7afc3a
public loc_7afc49
public loc_7afc58
public loc_7afc65
public loc_7afcb0
public loc_7afcb4
public loc_7afcb8
public loc_7afcc1
public loc_7afccc
public loc_7afccf
.text segment byte public use32 'CODE'
sub_7aface:
push ebp
mov ebp, esp
push ecx
push esi
push edi
mov edi, dword ptr [ebp + 8]
mov eax, dword ptr [edi]
mov esi, ecx
cmp dword ptr [esi + 060h], eax
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + eax*4]
jne short loc_7afb1b
mov eax, dword ptr [edi + 8]
xor ecx, ecx
cmp eax, dword ptr [esi + 070h]
mov dword ptr [ebp + 8], ecx
mov dword ptr [ebp - 4], eax
jb short loc_7afb00
push offset aMaximumTempReg
jmp near ptr loc_7afbe0
loc_7afb00:
mov edx, dword ptr [esi + 08Ch]
test edx, edx
je short loc_7afb4a
cmp eax, edx
jb short loc_7afb4a
push 3
sub eax, edx
pop ecx
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp + 8], ecx
jmp short loc_7afb4a
loc_7afb1b:
mov ecx, dword ptr [ecx + 4]
test cl, 8
mov eax, 0100h
je short loc_7afb6c
db 085h,0C8h ; test eax, ecx
jne short loc_7afb70
mov eax, dword ptr [esi]
lea ecx, [ebp + 8]
push ecx
lea ecx, [ebp - 4]
push ecx
push edi
mov ecx, esi
call dword ptr [eax + 074h]
test eax, eax
jl near ptr loc_7afccf
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ebp - 4]
loc_7afb4a:
mov edx, dword ptr [edi + 020h]
push ebx
and edx, 0F0000h
xor ebx, ebx
cmp edx, 080000h
jne near ptr loc_7afbfe
mov ebx, 01000000h
jmp near ptr loc_7afc65
loc_7afb6c:
db 085h,0C8h ; test eax, ecx
je short loc_7afbba
loc_7afb70:
test cl, 040h
jne short loc_7afbc3
mov eax, dword ptr [edi + 8]
cmp eax, dword ptr [esi + 078h]
mov dword ptr [ebp - 4], eax
jb short loc_7afb8c
push offset aMaximumConstan
push 0119Bh
jmp short loc_7afbe5
loc_7afb8c:
cmp eax, 0800h
jae short loc_7afb97
push 2
jmp short loc_7afba0
loc_7afb97:
cmp eax, 01000h
jae short loc_7afba3
push 0Bh
loc_7afba0:
pop ecx
jmp short loc_7afbad
loc_7afba3:
cmp eax, 01800h
sbb ecx, ecx
add ecx, 0Dh
loc_7afbad:
and eax, 07FFh
mov dword ptr [ebp + 8], ecx
mov dword ptr [ebp - 4], eax
jmp short loc_7afb4a
loc_7afbba:
test cl, 040h
je near ptr loc_7afcb8
loc_7afbc3:
mov eax, dword ptr [edi + 8]
cmp eax, dword ptr [esi + 088h]
push 0Ah
pop ecx
mov dword ptr [ebp + 8], ecx
mov dword ptr [ebp - 4], eax
jb near ptr loc_7afb4a
push offset aMaximumSampler
loc_7afbe0:
push 01199h
loc_7afbe5:
mov eax, dword ptr [esi + 098h]
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
mov eax, 088760B59h
jmp near ptr loc_7afccc
loc_7afbfe:
cmp edx, 020000h
jne short loc_7afc0d
mov ebx, 02000000h
jmp short loc_7afc65
loc_7afc0d:
cmp edx, 0A0000h
jne short loc_7afc1c
mov ebx, 03000000h
jmp short loc_7afc65
loc_7afc1c:
cmp edx, 060000h
jne short loc_7afc2b
mov ebx, 04000000h
jmp short loc_7afc65
loc_7afc2b:
cmp edx, 0E0000h
jne short loc_7afc3a
mov ebx, 05000000h
jmp short loc_7afc65
loc_7afc3a:
cmp edx, 010000h
jne short loc_7afc49
mov ebx, 06000000h
jmp short loc_7afc65
loc_7afc49:
cmp edx, 040000h
jne short loc_7afc58
mov ebx, 07000000h
jmp short loc_7afc65
loc_7afc58:
cmp edx, 0C0000h
jne short loc_7afc65
mov ebx, 08000000h
loc_7afc65:
mov edx, ecx
or edx, 0FFFFFFF8h
shl edx, 014h
and ecx, 018h
or edx, ecx
shl edx, 8
and eax, 07FFh
or edx, eax
mov eax, dword ptr [ebp + 0Ch]
or edx, ebx
mov dword ptr [eax], edx
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [ebp + 010h]
mov dword ptr [edx], ecx
cmp dword ptr [edi + 4], -1
pop ebx
je short loc_7afcb4
cmp dword ptr [esi + 0E8h], 0
jne short loc_7afcb0
mov eax, dword ptr [esi + 098h]
push offset aTargetDoesNotS
push 0119Fh
push dword ptr [eax + 034h]
jmp short loc_7afcc1
loc_7afcb0:
or byte ptr [eax + 1], 020h
loc_7afcb4:
xor eax, eax
jmp short loc_7afccf
loc_7afcb8:
push offset aInternalErr_20
push 0
push 0
loc_7afcc1:
push esi
call near ptr sub_7899a1
mov eax, 080004005h
loc_7afccc:
add esp, 010h
loc_7afccf:
pop edi
pop esi
leave
ret 0Ch
.text ends
end
