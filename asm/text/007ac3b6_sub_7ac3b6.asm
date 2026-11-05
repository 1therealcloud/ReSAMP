.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c10:byte
extern unknown_libname_38:near
public sub_7ac3b6
public loc_7ac3fe
public loc_7ac40e
public loc_7ac42f
public loc_7ac432
.text segment byte public use32 'CODE'
sub_7ac3b6:
push ebp
mov ebp, esp
push -1
push offset unk_881c10
push offset unknown_libname_38
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ecx
sub esp, 01Ch
push ebx
push esi
push edi
mov dword ptr [ebp - 018h], esp
mov eax, 1
cpuid
mov dword ptr [ebp - 02Ch], eax
mov dword ptr [ebp - 028h], edx
mov dword ptr [ebp - 01Ch], ebx
mov eax, dword ptr [ebp - 028h]
and eax, 0800000h
test eax, eax
jne short loc_7ac3fe
xor eax, eax
jmp short loc_7ac432
loc_7ac3fe:
mov eax, dword ptr [ebp - 028h]
and eax, 02000000h
test eax, eax
jne short loc_7ac40e
xor eax, eax
jmp short loc_7ac432
loc_7ac40e:
and dword ptr [ebp - 4], 0
xorps xmm0, xmm0
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_7ac42f
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
and dword ptr [ebp - 034h], 0
or dword ptr [ebp - 4], 0FFFFFFFFh
mov eax, dword ptr [ebp - 034h]
jmp short loc_7ac432
loc_7ac42f:
xor eax, eax
inc eax
loc_7ac432:
mov ecx, dword ptr [ebp - 010h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
