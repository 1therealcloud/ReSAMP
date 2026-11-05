.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b488c:near
public sub_7aaa1f
public loc_7aaa3d
public loc_7aaa53
public loc_7aaa56
.text segment byte public use32 'CODE'
sub_7aaa1f:
push ebp
mov ebp, esp
push ecx
mov eax, dword ptr [ecx + 098h]
mov edx, dword ptr [eax + 0Ch]
and dword ptr [ebp - 4], 0
test edx, edx
jbe short loc_7aaa56
push ebx
push esi
mov esi, dword ptr [eax + 010h]
push edi
mov edi, dword ptr [ecx + 014h]
loc_7aaa3d:
mov ebx, dword ptr [esi]
mov ebx, dword ptr [edi + ebx*4]
test byte ptr [ebx + 01Bh], 2
je short loc_7aaa53
inc dword ptr [ebp - 4]
add esi, 4
cmp dword ptr [ebp - 4], edx
jb short loc_7aaa3d
loc_7aaa53:
pop edi
pop esi
pop ebx
loc_7aaa56:
push 0
push 0
push dword ptr [eax + 4]
push edx
push dword ptr [eax + 8]
push dword ptr [eax + 010h]
xor eax, eax
cmp dword ptr [ebp - 4], edx
setne al
dec eax
and eax, 040h
add eax, 0Fh
push eax
call near ptr sub_7b488c
leave
ret
.text ends
end
