.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12FxSystemBP_c17FreePrtFromSystemEP10FxSystem_c
public loc_4aa1c2
public loc_4aa1db
public loc_4aa1e3
.text segment byte public use32 'CODE'
_ZN12FxSystemBP_c17FreePrtFromSystemEP10FxSystem_c:
push ebx
push esi
push edi
mov edi, ecx
mov al, byte ptr [edi + 01Bh]
xor esi, esi
test al, al
jle short loc_4aa1db
mov ebx, dword ptr [esp + 010h]
loc_4aa1c2:
mov eax, dword ptr [edi + 01Ch]
mov ecx, dword ptr [eax + esi*4]
mov edx, dword ptr [ecx]
push ebx
call dword ptr [edx + 018h]
test al, al
jne short loc_4aa1e3
movsx eax, byte ptr [edi + 01Bh]
inc esi
cmp esi, eax
jl short loc_4aa1c2
loc_4aa1db:
pop edi
pop esi
xor al, al
pop ebx
ret 4
loc_4aa1e3:
pop edi
pop esi
mov al, 1
pop ebx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
