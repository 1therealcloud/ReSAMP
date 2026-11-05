.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b25ab:near
extern sub_7b3be1:near
public sub_7b3f4b
public loc_7b3f66
public loc_7b3f79
public loc_7b3f8c
public loc_7b3f96
public loc_7b4009
.text segment byte public use32 'CODE'
sub_7b3f4b:
mov eax, dword ptr [esp + 4]
cmp eax, 0800h
push esi
push edi
mov edi, ecx
jae short loc_7b3f66
and eax, 07FFh
or eax, 0A0000000h
jmp short loc_7b3f96
loc_7b3f66:
cmp eax, 01000h
jae short loc_7b3f79
and eax, 07FFh
or eax, 0B0000800h
jmp short loc_7b3f96
loc_7b3f79:
cmp eax, 01800h
jae short loc_7b3f8c
and eax, 07FFh
or eax, 0C0000800h
jmp short loc_7b3f96
loc_7b3f8c:
and eax, 07FFh
or eax, 0D0000800h
loc_7b3f96:
push 051h
mov ecx, edi
mov esi, eax
call near ptr sub_7b3be1
test eax, eax
jl short loc_7b4009
mov eax, dword ptr [edi]
push 0F0000h
push esi
mov ecx, edi
call dword ptr [eax + 054h]
test eax, eax
jl short loc_7b4009
mov esi, dword ptr [esp + 010h]
push dword ptr [esi]
mov ecx, edi
call near ptr sub_7b25ab
test eax, eax
jl short loc_7b4009
push dword ptr [esi + 4]
mov ecx, edi
call near ptr sub_7b25ab
test eax, eax
jl short loc_7b4009
push dword ptr [esi + 8]
mov ecx, edi
call near ptr sub_7b25ab
test eax, eax
jl short loc_7b4009
push dword ptr [esi + 0Ch]
mov ecx, edi
call near ptr sub_7b25ab
test eax, eax
jl short loc_7b4009
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 050h]
test eax, eax
jl short loc_7b4009
mov ecx, edi
call near ptr sub_7affb1
test eax, eax
jl short loc_7b4009
xor eax, eax
loc_7b4009:
pop edi
pop esi
ret 8
.text ends
end
