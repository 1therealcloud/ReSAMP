.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aGenuineintel:byte
extern unk_881bf0:byte
extern unknown_libname_38:near
public sub_7ac299
public loc_7ac2fb
public loc_7ac305
public loc_7ac308
.text segment byte public use32 'CODE'
sub_7ac299:
push ebp
mov ebp, esp
push -1
push offset unk_881bf0
push offset unknown_libname_38
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ecx
sub esp, 038h
push ebx
push esi
push edi
mov dword ptr [ebp - 018h], esp
mov esi, offset aGenuineintel
lea edi, [ebp - 034h]
movsd
movsd
movsd
movsb
and dword ptr [ebp - 4], 0
xor eax, eax
cpuid
mov dword ptr [ebp - 03Ch], eax
mov dword ptr [ebp - 04Ch], ebx
mov dword ptr [ebp - 048h], edx
mov dword ptr [ebp - 044h], ecx
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_7ac2fb
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
and dword ptr [ebp - 050h], 0
or dword ptr [ebp - 4], 0FFFFFFFFh
mov eax, dword ptr [ebp - 050h]
jmp short loc_7ac308
loc_7ac2fb:
cmp dword ptr [ebp - 03Ch], 0
jne short loc_7ac305
xor eax, eax
jmp short loc_7ac308
loc_7ac305:
xor eax, eax
inc eax
loc_7ac308:
mov ecx, dword ptr [ebp - 010h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
