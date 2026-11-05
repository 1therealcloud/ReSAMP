.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK11CEventGroup14GetEventOfTypeEi
public loc_4ab668
public loc_4ab687
public loc_4ab68b
.text segment byte public use32 'CODE'
_ZNK11CEventGroup14GetEventOfTypeEi:
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 8]
xor eax, eax
xor esi, esi
test ecx, ecx
jle short loc_4ab68b
mov ebp, dword ptr [esp + 014h]
lea ebx, [edi + 0Ch]
loc_4ab668:
mov ecx, dword ptr [ebx]
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
cmp ebp, eax
je short loc_4ab687
mov eax, dword ptr [edi + 8]
inc esi
add ebx, 4
cmp esi, eax
jl short loc_4ab668
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret 4
loc_4ab687:
mov eax, dword ptr [edi + esi*4 + 0Ch]
loc_4ab68b:
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
