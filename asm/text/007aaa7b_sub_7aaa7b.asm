.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aRelativeAddr_3:byte
extern sub_7899a1:near
extern sub_7affb1:near
extern sub_7b3be1:near
public sub_7aaa7b
public loc_7aaac3
public loc_7aaadb
public loc_7aaaed
public loc_7aab70
public loc_7aab71
.text segment byte public use32 'CODE'
sub_7aaa7b:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [ebp + 8]
mov ebx, dword ptr [eax + ecx*4]
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
cmp eax, 0100h
ja short loc_7aaac3
mov eax, dword ptr [esi + 098h]
push offset aRelativeAddr_3
push 0119Fh
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004001h
jmp near ptr loc_7aab71
loc_7aaac3:
mov eax, dword ptr [ebx + 4]
cmp eax, -1
je short loc_7aaadb
push eax
mov ecx, esi
call near ptr sub_7aaa7b
test eax, eax
jl near ptr loc_7aab71
loc_7aaadb:
mov eax, dword ptr [ebp + 8]
cmp dword ptr [esi + 0CCh], eax
jne short loc_7aaaed
xor eax, eax
jmp near ptr loc_7aab71
loc_7aaaed:
push 1
mov ecx, esi
call near ptr sub_7b3be1
test eax, eax
jl short loc_7aab71
mov eax, dword ptr [esi]
push edi
mov edi, 010000h
push edi
push 0B0000000h
mov ecx, esi
call dword ptr [eax + 054h]
test eax, eax
jl short loc_7aab70
mov eax, dword ptr [esi]
lea ecx, [ebp - 4]
push ecx
lea ecx, [ebp - 0Ch]
push ecx
push ebx
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl short loc_7aab70
mov eax, dword ptr [esi]
lea ecx, [ebp - 8]
push ecx
push edi
push 1
lea ecx, [ebp + 8]
push ecx
mov ecx, esi
call dword ptr [eax + 068h]
test eax, eax
jl short loc_7aab70
push dword ptr [ebp - 4]
mov eax, dword ptr [esi]
push dword ptr [ebp - 8]
mov ecx, esi
push dword ptr [ebp - 0Ch]
call dword ptr [eax + 058h]
test eax, eax
jl short loc_7aab70
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 050h]
test eax, eax
jl short loc_7aab70
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7aab70
mov eax, dword ptr [ebp + 8]
mov dword ptr [esi + 0CCh], eax
xor eax, eax
loc_7aab70:
pop edi
loc_7aab71:
pop esi
pop ebx
leave
ret 4
.text ends
end
