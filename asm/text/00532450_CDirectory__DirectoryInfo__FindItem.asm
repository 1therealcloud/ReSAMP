.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strcasecmp:near
public CDirectory__DirectoryInfo__FindItem
public loc_532465
public loc_532484
public loc_53248d
.text segment byte public use32 'CODE'
CDirectory__DirectoryInfo__FindItem:
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
push edi
xor edi, edi
test eax, eax
jle short loc_532484
mov ebp, dword ptr [esp + 014h]
xor ebx, ebx
loc_532465:
mov eax, dword ptr [esi]
lea ecx, [ebx + eax*1 + 8]
push ebp
push ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_53248d
mov eax, dword ptr [esi + 8]
inc edi
add ebx, 020h
cmp edi, eax
jl short loc_532465
loc_532484:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret 4
loc_53248d:
mov ecx, dword ptr [esi]
mov eax, edi
pop edi
pop esi
shl eax, 5
pop ebp
add eax, ecx
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
