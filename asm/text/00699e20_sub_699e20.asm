.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_699e20
public loc_699e30
public loc_699e3d
public loc_699e49
public loc_699e56
public loc_699e63
public loc_699e70
public loc_699e7d
public loc_699e8a
public loc_699e97
public loc_699ea4
public loc_699eb1
public loc_699ecf
.text segment byte public use32 'CODE'
sub_699e20:
push ebx
push esi
push edi
xor edx, edx
lea eax, [ecx + 4]
lea esi, [ecx + 8]
mov ebx, 3
loc_699e30:
mov edi, dword ptr [esi - 4]
test edi, edi
je short loc_699e3d
mov dword ptr [eax], edi
inc edx
add eax, 4
loc_699e3d:
mov edi, dword ptr [esi]
test edi, edi
je short loc_699e49
mov dword ptr [eax], edi
inc edx
add eax, 4
loc_699e49:
mov edi, dword ptr [esi + 4]
test edi, edi
je short loc_699e56
mov dword ptr [eax], edi
inc edx
add eax, 4
loc_699e56:
mov edi, dword ptr [esi + 8]
test edi, edi
je short loc_699e63
mov dword ptr [eax], edi
inc edx
add eax, 4
loc_699e63:
mov edi, dword ptr [esi + 0Ch]
test edi, edi
je short loc_699e70
mov dword ptr [eax], edi
inc edx
add eax, 4
loc_699e70:
mov edi, dword ptr [esi + 010h]
test edi, edi
je short loc_699e7d
mov dword ptr [eax], edi
inc edx
add eax, 4
loc_699e7d:
mov edi, dword ptr [esi + 014h]
test edi, edi
je short loc_699e8a
mov dword ptr [eax], edi
inc edx
add eax, 4
loc_699e8a:
mov edi, dword ptr [esi + 018h]
test edi, edi
je short loc_699e97
mov dword ptr [eax], edi
inc edx
add eax, 4
loc_699e97:
mov edi, dword ptr [esi + 01Ch]
test edi, edi
je short loc_699ea4
mov dword ptr [eax], edi
inc edx
add eax, 4
loc_699ea4:
mov edi, dword ptr [esi + 020h]
test edi, edi
je short loc_699eb1
mov dword ptr [eax], edi
inc edx
add eax, 4
loc_699eb1:
add esi, 028h
dec ebx
jne near ptr loc_699e30
cmp edx, 01Eh
jge short loc_699ecf
lea edi, [ecx + edx*4 + 4]
mov ecx, 01Eh
sub ecx, edx
xor eax, eax
rep stosd
loc_699ecf:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
