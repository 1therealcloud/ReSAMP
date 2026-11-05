.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7affb1
public loc_7afff7
public loc_7b001b
public loc_7b001d
.text segment byte public use32 'CODE'
sub_7affb1:
push ebp
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 0108h]
xor ebp, ebp
cmp edi, ebp
je short loc_7b001b
mov edx, dword ptr [esi + 0B0h]
mov eax, dword ptr [esi + 0A4h]
cmp edx, eax
jae short loc_7b001b
cmp dword ptr [esi + 038h], ebp
jne short loc_7b001b
mov ecx, dword ptr [esi + 098h]
push ebx
xor ebx, ebx
test ecx, ecx
je short loc_7afff7
mov ecx, dword ptr [ecx + 034h]
test ecx, ecx
je short loc_7afff7
cmp dword ptr [ecx + 4], 0Ch
jne short loc_7afff7
mov ebx, dword ptr [ecx + 040h]
mov ebp, dword ptr [ecx + 044h]
loc_7afff7:
mov ecx, dword ptr [edi]
sub eax, edx
push eax
mov eax, dword ptr [esi + 0A0h]
lea eax, [eax + edx*4]
push eax
push ebp
push ebx
push edi
call dword ptr [ecx + 010h]
mov ecx, dword ptr [esi + 0A4h]
mov dword ptr [esi + 0B0h], ecx
pop ebx
jmp short loc_7b001d
loc_7b001b:
xor eax, eax
loc_7b001d:
pop edi
pop esi
pop ebp
ret
.text ends
end
