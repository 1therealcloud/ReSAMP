.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aAuthenticamd:byte
extern aUnknownvendr:byte
public sub_7ac746
public loc_7ac822
.text segment byte public use32 'CODE'
sub_7ac746:
push ebp
mov ebp, esp
sub esp, 028h
push ebx
push esi
push edi
mov esi, offset aUnknownvendr
lea edi, [ebp - 018h]
movsd
movsd
movsd
movsb
mov esi, offset aAuthenticamd
lea edi, [ebp - 028h]
movsd
movsd
movsd
movsb
xor eax, eax
xor ebx, ebx
xor ecx, ecx
xor edx, edx
cpuid
mov dword ptr [ebp - 4], 1
xor eax, eax
cpuid
mov dword ptr [ebp - 018h], ebx
mov dword ptr [ebp - 014h], edx
mov dword ptr [ebp - 010h], ecx
test eax, eax
je near ptr loc_7ac822
or dword ptr [ebp - 4], 2
mov eax, 1
cpuid
mov dword ptr [ebp - 8], eax
mov ecx, 0800000h
and ecx, edx
neg ecx
sbb ecx, ecx
and ecx, 020h
or dword ptr [ebp - 4], ecx
mov ecx, 02000000h
and ecx, edx
neg ecx
sbb ecx, ecx
and ecx, 040h
or dword ptr [ebp - 4], ecx
mov eax, 080000000h
cpuid
cmp eax, 080000000h
jbe short loc_7ac822
or dword ptr [ebp - 4], 4
mov eax, 080000001h
cpuid
mov ecx, 080000000h
and ecx, edx
neg ecx
sbb ecx, ecx
and ecx, 080h
or dword ptr [ebp - 4], ecx
lea esi, [ebp - 028h]
lea edi, [ebp - 018h]
mov ecx, 0Ch
cld
repe cmpsb
mov ecx, 040000000h
and ecx, edx
neg ecx
sbb ecx, ecx
and ecx, 0100h
or dword ptr [ebp - 4], ecx
mov ecx, 0400000h
and ecx, edx
neg ecx
sbb ecx, ecx
and ecx, 0200h
or dword ptr [ebp - 4], ecx
jmp short loc_7ac822
loc_7ac822:
mov eax, dword ptr [ebp - 4]
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
