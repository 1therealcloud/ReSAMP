.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErrorUnexpec:byte
extern sub_7899a1:near
extern sub_7affb1:near
extern sub_7b25ab:near
extern sub_7b3be1:near
public sub_7a6619
public loc_7a6642
public loc_7a667c
public loc_7a668a
public loc_7a6698
public loc_7a66b2
public loc_7a66b3
.text segment byte public use32 'CODE'
sub_7a6619:
push esi
push 0200001Fh
mov esi, ecx
call near ptr sub_7b3be1
test eax, eax
jl near ptr loc_7a66b3
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 020h]
cmp eax, 0100000h
jne short loc_7a667c
push 090000000h
loc_7a6642:
mov ecx, esi
call near ptr sub_7b25ab
test eax, eax
jl short loc_7a66b2
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [esi]
and ecx, 07FFh
or ecx, 0A0000800h
push 0F0000h
push ecx
mov ecx, esi
call dword ptr [eax + 054h]
test eax, eax
jl short loc_7a66b2
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7a66b2
xor eax, eax
jmp short loc_7a66b2
loc_7a667c:
cmp eax, 0200000h
jne short loc_7a668a
push 0A0000000h
jmp short loc_7a6642
loc_7a668a:
cmp eax, 0400000h
jne short loc_7a6698
push 098000000h
jmp short loc_7a6642
loc_7a6698:
push offset aInternalErrorUnexpec
push 012CEh
push 0
push esi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
loc_7a66b2:
pop edi
loc_7a66b3:
pop esi
ret 4
.text ends
end
