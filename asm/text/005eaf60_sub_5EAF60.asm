.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EAF60
public loc_5eaf6e
public loc_5eaf84
public loc_5eaf90
public loc_5eafa9
public loc_5eafc0
.text segment byte public use32 'CODE'
_sub_5EAF60:
push ebp
mov ebp, ecx
mov eax, dword ptr [ebp + 030h]
test eax, eax
jne short loc_5eaf6e
xor edx, edx
jmp short loc_5eaf84
loc_5eaf6e:
mov ecx, dword ptr [ebp + 034h]
sub ecx, eax
mov eax, 066666667h
imul ecx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5eaf84:
test edx, edx
jle short loc_5eafc0
push ebx
push esi
push edi
xor edi, edi
mov ebx, edx
nop
loc_5eaf90:
mov esi, dword ptr [ebp + 030h]
mov ecx, dword ptr [esi + edi*1 + 4]
add esi, edi
test ecx, ecx
mov dword ptr [esi], 0
je short loc_5eafa9
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5eafa9:
add edi, 014h
dec ebx
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0FFFFFFFFh
jne short loc_5eaf90
pop edi
pop esi
pop ebx
loc_5eafc0:
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
