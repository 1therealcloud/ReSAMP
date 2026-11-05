.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7aeeca:near
extern sub_7b19fd:near
extern unk_862d10:byte
public sub_7b1b7f
public loc_7b1bda
public loc_7b1bdf
public loc_7b1c0c
public loc_7b1c10
.text segment byte public use32 'CODE'
sub_7b1b7f:
push ecx
push esi
mov esi, ecx
mov edx, dword ptr [esi + 098h]
mov ecx, dword ptr [edx]
mov eax, ecx
and eax, 0FF000000h
cmp eax, 025000000h
push edi
mov dword ptr [esp + 8], 1
mov edi, 0FFFFFFh
jne short loc_7b1bdf
push ebx
mov ebx, dword ptr [edx + 8]
mov eax, ecx
and eax, edi
mov eax, dword ptr [ebx + eax*4]
mov ebx, dword ptr [esi + 014h]
mov eax, dword ptr [ebx + eax*4]
mov ebx, dword ptr [eax]
push ebp
mov ebp, dword ptr [esi + 010h]
mov ebx, dword ptr [ebp + ebx*4]
test byte ptr [ebx + 4], 080h
pop ebp
pop ebx
je short loc_7b1bda
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_862d10]
fnstsw ax
test ah, 044h
jnp short loc_7b1bdf
loc_7b1bda:
xor eax, eax
inc eax
jmp short loc_7b1c10
loc_7b1bdf:
push 1
push 2
push 0
and ecx, edi
or ecx, 024000000h
push edx
push ecx
mov ecx, esi
call near ptr sub_7aeeca
mov edi, eax
test edi, edi
je short loc_7b1c0c
push edi
mov ecx, esi
call near ptr sub_7b19fd
test eax, eax
jne short loc_7b1c10
and dword ptr [edi], eax
jmp short loc_7b1c10
loc_7b1c0c:
mov eax, dword ptr [esp + 8]
loc_7b1c10:
pop edi
pop esi
pop ecx
ret
.text ends
end
