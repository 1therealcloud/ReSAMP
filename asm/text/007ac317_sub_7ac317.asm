.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_881c00:byte
extern unknown_libname_38:near
public sub_7ac317
public loc_7ac35f
public loc_7ac36f
public loc_7ac37f
public loc_7ac3a4
public loc_7ac3a7
.text segment byte public use32 'CODE'
sub_7ac317:
push ebp
mov ebp, esp
push -1
push offset unk_881c00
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
jne short loc_7ac35f
xor eax, eax
jmp short loc_7ac3a7
loc_7ac35f:
mov eax, dword ptr [ebp - 028h]
and eax, 02000000h
test eax, eax
jne short loc_7ac36f
xor eax, eax
jmp short loc_7ac3a7
loc_7ac36f:
mov eax, dword ptr [ebp - 028h]
and eax, 04000000h
test eax, eax
jne short loc_7ac37f
xor eax, eax
jmp short loc_7ac3a7
loc_7ac37f:
and dword ptr [ebp - 4], 0
xorps xmm0, xmm0
xorpd xmm0, xmm0
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_7ac3a4
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
and dword ptr [ebp - 034h], 0
or dword ptr [ebp - 4], 0FFFFFFFFh
mov eax, dword ptr [ebp - 034h]
jmp short loc_7ac3a7
loc_7ac3a4:
xor eax, eax
inc eax
loc_7ac3a7:
mov ecx, dword ptr [ebp - 010h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
