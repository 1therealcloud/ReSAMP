.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_7b32c6:near
public sub_79d212
.text segment byte public use32 'CODE'
sub_79d212:
push ebx
push esi
push edi
mov esi, ecx
push 8
xor eax, eax
pop ecx
lea edi, [esi + 010Ch]
rep stosd
lea edi, [esi + 012Ch]
stosd
stosd
and dword ptr [esi + 0134h], 0
and dword ptr [esi + 0138h], 0
lea edi, [esi + 0140h]
push dword ptr [edi]
call near ptr _ZdlPv
lea ebx, [esi + 0144h]
push dword ptr [ebx]
call near ptr _ZdlPv
and dword ptr [edi], 0
and dword ptr [ebx], 0
pop ecx
pop ecx
push dword ptr [esp + 014h]
mov ecx, esi
push dword ptr [esp + 014h]
call near ptr sub_7b32c6
pop edi
pop esi
pop ebx
ret 8
.text ends
end
