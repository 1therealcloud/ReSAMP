.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtLCMapStringA:near
extern ___isctype_mt:near
public ___tolower_mt
public loc_825cae
public loc_825ccb
public loc_825cd4
public loc_825cd8
public loc_825cf9
public loc_825d02
public loc_825d2f
public loc_825d3c
public loc_825d49
public loc_825d4b
.text segment byte public use32 'CODE'
___tolower_mt:
push ebp
mov ebp, esp
push ecx
push ebx
mov ebx, dword ptr [ebp + 0Ch]
push esi
mov esi, dword ptr [ebp + 8]
cmp dword ptr [esi + 014h], 0
push edi
je near ptr loc_825d3c
cmp dword ptr [esi + 024h], 0
je short loc_825cae
cmp ebx, 07Fh
jbe near ptr loc_825d3c
loc_825cae:
xor edi, edi
inc edi
cmp ebx, 0100h
jae short loc_825cd8
cmp dword ptr [esi + 028h], edi
jle short loc_825ccb
push edi
push ebx
push esi
call near ptr ___isctype_mt
add esp, 0Ch
jmp short loc_825cd4
loc_825ccb:
mov eax, dword ptr [esi + 048h]
movzx eax, byte ptr [eax + ebx*2]
and eax, edi
loc_825cd4:
test eax, eax
je short loc_825d49
loc_825cd8:
mov edx, dword ptr [esi + 048h]
mov eax, ebx
sar eax, 8
movzx ecx, al
test byte ptr [edx + ecx*2 + 1], 080h
je short loc_825cf9
and byte ptr [ebp + 0Ah], 0
push 2
mov byte ptr [ebp + 8], al
mov byte ptr [ebp + 9], bl
pop eax
jmp short loc_825d02
loc_825cf9:
and byte ptr [ebp + 9], 0
mov byte ptr [ebp + 8], bl
mov eax, edi
loc_825d02:
push edi
push dword ptr [esi + 4]
lea ecx, [ebp - 4]
push 3
push ecx
push eax
lea eax, [ebp + 8]
push eax
push 0100h
push dword ptr [esi + 014h]
call near ptr ___crtLCMapStringA
add esp, 020h
test eax, eax
je short loc_825d49
cmp eax, edi
jne short loc_825d2f
movzx eax, byte ptr [ebp - 4]
jmp short loc_825d4b
loc_825d2f:
movzx ecx, byte ptr [ebp - 3]
xor eax, eax
mov ah, byte ptr [ebp - 4]
or eax, ecx
jmp short loc_825d4b
loc_825d3c:
cmp ebx, 041h
jl short loc_825d49
cmp ebx, 05Ah
lea eax, [ebx + 020h]
jle short loc_825d4b
loc_825d49:
mov eax, ebx
loc_825d4b:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
