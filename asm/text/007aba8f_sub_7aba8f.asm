.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b25ab:near
public sub_7aba8f
public loc_7abab7
public loc_7abad9
public loc_7abae0
public loc_7abaed
.text segment byte public use32 'CODE'
sub_7aba8f:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [esp + 010h]
mov esi, dword ptr [eax + ecx*4]
mov eax, dword ptr [esi + 4]
cmp eax, -1
je short loc_7abab7
push ebx
push eax
mov ecx, edi
call near ptr sub_7aba8f
test eax, eax
jl short loc_7abad9
loc_7abab7:
push dword ptr [esi]
mov ecx, edi
call near ptr sub_7b25ab
test eax, eax
jl short loc_7abad9
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 8]
lea eax, [ecx + eax*4]
push eax
mov ecx, edi
call near ptr sub_7b25ab
test eax, eax
jge short loc_7abae0
loc_7abad9:
mov eax, 08007000Eh
jmp short loc_7abaed
loc_7abae0:
mov eax, dword ptr [edi + 0A0h]
lea eax, [eax + ebx*4]
inc dword ptr [eax]
xor eax, eax
loc_7abaed:
pop edi
pop esi
pop ebx
ret 8
.text ends
end
