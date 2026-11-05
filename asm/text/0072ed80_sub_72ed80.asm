.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_72ec80:near
public sub_72ed80
public loc_72ed92
public loc_72edb0
public loc_72edd2
public loc_72ede0
public loc_72edeb
public loc_72edf3
public loc_72ee2a
.text segment byte public use32 'CODE'
sub_72ed80:
push ebx
mov ebx, dword ptr [esp + 8]
test bl, 0Fh
push esi
push edi
je short loc_72ed92
and ebx, 0FFFFFFF0h
add ebx, 010h
loc_72ed92:
mov eax, dword ptr [ecx + 038h]
test eax, eax
je short loc_72edd2
cmp ebx, 0400h
ja short loc_72edd2
mov esi, ebx
shr esi, 4
dec esi
cmp esi, 040h
jge short loc_72edd2
imul esi, esi, 03Ch
nop
loc_72edb0:
mov eax, dword ptr [ecx + 038h]
mov edx, dword ptr [eax + esi*1 + 010h]
add eax, esi
lea edi, [eax + 018h]
cmp edx, edi
jne short loc_72edf3
mov edi, dword ptr [eax + 034h]
inc edi
add esi, 03Ch
cmp esi, 0F00h
mov dword ptr [eax + 034h], edi
jl short loc_72edb0
loc_72edd2:
mov eax, dword ptr [ecx + 018h]
lea esi, [ecx + 020h]
cmp eax, esi
je short loc_72edeb
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_72ede0:
cmp dword ptr [eax], ebx
jae short loc_72ee2a
mov eax, dword ptr [eax + 010h]
cmp eax, esi
jne short loc_72ede0
loc_72edeb:
pop edi
pop esi
xor eax, eax
pop ebx
ret 4
loc_72edf3:
dec dword ptr [eax + 038h]
mov edi, dword ptr [edx + 014h]
mov esi, dword ptr [edx + 010h]
mov dword ptr [esi + 014h], edi
mov esi, dword ptr [edx + 014h]
mov edi, dword ptr [edx + 010h]
lea eax, [edx + 010h]
mov dword ptr [esi + 010h], edi
mov byte ptr [edx + 4], 1
mov si, word ptr [ecx + 044h]
mov word ptr [edx + 6], si
mov edx, dword ptr [edx]
mov esi, dword ptr [ecx + 040h]
add edx, 010h
add esi, edx
pop edi
mov dword ptr [ecx + 040h], esi
pop esi
pop ebx
ret 4
loc_72ee2a:
mov edx, dword ptr [eax + 010h]
mov edi, dword ptr [eax + 014h]
lea esi, [eax + 010h]
mov dword ptr [edx + 014h], edi
mov edx, dword ptr [eax + 014h]
mov edi, dword ptr [esi]
mov dword ptr [edx + 010h], edi
mov edx, dword ptr [eax]
push ebx
lea edx, [edx + eax*1 + 010h]
push edx
push eax
call near ptr sub_72ec80
pop edi
mov eax, esi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
