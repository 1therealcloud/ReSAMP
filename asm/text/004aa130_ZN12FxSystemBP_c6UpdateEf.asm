.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12FxSystemBP_c6UpdateEf
public loc_4aa142
public loc_4aa158
.text segment byte public use32 'CODE'
_ZN12FxSystemBP_c6UpdateEf:
push esi
push edi
mov edi, ecx
mov al, byte ptr [edi + 01Bh]
xor esi, esi
test al, al
jle short loc_4aa158
push ebx
mov ebx, dword ptr [esp + 010h]
loc_4aa142:
mov eax, dword ptr [edi + 01Ch]
mov ecx, dword ptr [eax + esi*4]
mov edx, dword ptr [ecx]
push ebx
call dword ptr [edx + 010h]
movsx eax, byte ptr [edi + 01Bh]
inc esi
cmp esi, eax
jl short loc_4aa142
pop ebx
loc_4aa158:
pop edi
xor eax, eax
pop esi
ret 4
db 090h
.text ends
end
