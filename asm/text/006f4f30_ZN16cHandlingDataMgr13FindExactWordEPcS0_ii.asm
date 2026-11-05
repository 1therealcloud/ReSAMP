.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strncmp:near
extern strncpy:near
public _ZN16cHandlingDataMgr13FindExactWordEPcS0_ii
public loc_6f4f41
public loc_6f4f46
public loc_6f4f89
.text segment byte public use32 'CODE'
_ZN16cHandlingDataMgr13FindExactWordEPcS0_ii:
sub esp, 014h
push ebx
push ebp
mov ebp, dword ptr [esp + 020h]
push esi
push edi
mov edi, dword ptr [esp + 02Ch]
xor ebx, ebx
loc_6f4f41:
mov eax, edi
lea edx, [eax + 1]
loc_6f4f46:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_6f4f46
sub eax, edx
mov esi, eax
push esi
lea eax, [esp + 014h]
push edi
push eax
call near ptr strncpy
push esi
lea ecx, [esp + 020h]
push ecx
push ebp
call near ptr strncmp
add esp, 018h
test eax, eax
je short loc_6f4f89
mov ecx, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 034h]
inc ebx
add edi, ecx
cmp ebx, eax
jl short loc_6f4f41
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret 010h
loc_6f4f89:
pop edi
pop esi
pop ebp
mov eax, ebx
pop ebx
add esp, 014h
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
