.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_56D2E0
public loc_56d306
public loc_56d310
public loc_56d32b
public loc_56d345
public loc_56d35c
.text segment byte public use32 'CODE'
_sub_56D2E0:
push ecx
mov ecx, dword ptr [esp + 8]
test ecx, ecx
push ebp
mov ebp, dword ptr [esp + 010h]
push edi
mov dword ptr [esp + 8], 0
mov edi, 1
jge short loc_56d306
mov byte ptr [ebp], 02Dh
mov dword ptr [esp + 8], edi
neg ecx
loc_56d306:
cmp cx, 0Ah
mov edx, ecx
jl short loc_56d32b
mov edi, edi
loc_56d310:
movsx edx, dx
mov eax, 066666667h
imul edx
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
inc edi
cmp dx, 0Ah
jge short loc_56d310
loc_56d32b:
test di, di
jle short loc_56d35c
movsx eax, word ptr [esp + 8]
push ebx
push esi
movsx edx, di
mov esi, ebp
add esi, edx
lea esi, [eax + esi*1 - 1]
movzx ebx, di
loc_56d345:
mov eax, ecx
cdq
mov ecx, 0Ah
idiv ecx
add dl, 030h
mov byte ptr [esi], dl
dec esi
dec ebx
mov ecx, eax
jne short loc_56d345
pop esi
pop ebx
loc_56d35c:
movsx eax, word ptr [esp + 8]
movsx edx, di
add ebp, edx
pop edi
mov byte ptr [eax + ebp*1], 0
pop ebp
pop ecx
ret
db 090h,090h
.text ends
end
