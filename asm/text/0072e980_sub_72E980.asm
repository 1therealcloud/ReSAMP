.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72E980
public loc_72e992
public loc_72e9a3
public loc_72e9b2
public loc_72e9c0
public loc_72e9cb
public loc_72e9d1
.text segment byte public use32 'CODE'
_sub_72E980:
mov edx, dword ptr [ecx + 018h]
push ebx
push esi
mov esi, dword ptr [edx + 010h]
push edi
lea edi, [ecx + 020h]
xor eax, eax
cmp esi, edi
je short loc_72e9a3
loc_72e992:
cmp edx, edi
je short loc_72e9a3
mov ebx, dword ptr [edx]
mov edx, esi
mov esi, dword ptr [edx + 010h]
add eax, ebx
cmp esi, edi
jne short loc_72e992
loc_72e9a3:
mov ecx, dword ptr [ecx + 038h]
test ecx, ecx
je short loc_72e9d1
lea edx, [ecx + 018h]
mov esi, 040h
loc_72e9b2:
mov ecx, dword ptr [edx - 8]
cmp ecx, edx
je short loc_72e9cb
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_72e9c0:
mov ebx, dword ptr [ecx]
mov ecx, dword ptr [ecx + 010h]
add eax, ebx
cmp ecx, edx
jne short loc_72e9c0
loc_72e9cb:
add edx, 03Ch
dec esi
jne short loc_72e9b2
loc_72e9d1:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
