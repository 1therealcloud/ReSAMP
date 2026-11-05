.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern aB_:byte
extern aBooleanConstan:byte
extern aI_:byte
extern aIntegerConstan:byte
extern sub_783c43:near
extern sub_79665b:near
public sub_783cf8
public loc_783d42
public loc_783d44
public loc_783d4b
public loc_783d87
public loc_783d94
public loc_783dc8
public loc_783dd3
.text segment byte public use32 'CODE'
sub_783cf8:
push ebp
mov ebp, esp
sub esp, 020h
push ebx
push esi
mov esi, dword ptr [ebp + 8]
push edi
push 8
mov ebx, ecx
pop ecx
lea edi, [ebp - 020h]
rep movsd
mov edi, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebx]
lea eax, [edi + 2]
xor esi, esi
push esi
mov dword ptr [ebp - 018h], eax
lea eax, [ebp + 0Ch]
push eax
push 2
push dword ptr [ebx + 4]
lea eax, [ebp - 020h]
push esi
push esi
push eax
push 1
mov dword ptr [ebp - 020h], 0Ah
call near ptr sub_79665b
test eax, eax
je short loc_783d4b
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], esi
loc_783d42:
xor eax, eax
loc_783d44:
pop edi
pop esi
pop ebx
leave
ret 0Ch
loc_783d4b:
mov edx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 0Ch]
push esi
push edx
push dword ptr [eax + 020h]
call near ptr sub_783c43
cmp eax, esi
jl short loc_783d44
mov cx, word ptr [edi]
mov eax, offset aB_
cmp cx, word ptr [eax]
jne short loc_783d94
cmp dword ptr [edx], 1
jne short loc_783d87
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 020h]
cmp dword ptr [eax + 4], 8
jne short loc_783d87
cmp dword ptr [eax + 010h], esi
jne short loc_783d87
cmp dword ptr [eax + 014h], esi
je short loc_783d42
loc_783d87:
push edi
push offset aBooleanConstan
push 0B54h
jmp short loc_783dd3
loc_783d94:
mov cx, word ptr [edi]
mov eax, offset aI_
cmp cx, word ptr [eax]
jne short loc_783d42
cmp dword ptr [edx], 1
jne short loc_783dc8
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 020h]
cmp dword ptr [eax + 4], 8
jne short loc_783dc8
cmp dword ptr [eax + 010h], 1
jne short loc_783dc8
cmp dword ptr [eax + 014h], 4
jne short loc_783dc8
cmp dword ptr [eax + 01Ch], 3
jae near ptr loc_783d42
loc_783dc8:
push edi
push offset aIntegerConstan
push 0B55h
loc_783dd3:
mov eax, dword ptr [ebx]
mov eax, dword ptr [eax + 4]
push dword ptr [ebp + 8]
add eax, 4
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
mov eax, 080004005h
jmp near ptr loc_783d44
.text ends
end
