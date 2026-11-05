.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F3460
public loc_4f3471
public loc_4f3473
public loc_4f3482
public loc_4f3495
.text segment byte public use32 'CODE'
_sub_4F3460:
push esi
mov esi, dword ptr [ecx + 018h]
cmp esi, 010h
push edi
lea eax, [ecx + 4]
jb short loc_4f3471
mov edx, dword ptr [eax]
jmp short loc_4f3473
loc_4f3471:
mov edx, eax
loc_4f3473:
mov edi, dword ptr [esp + 0Ch]
cmp edx, edi
ja short loc_4f3495
cmp esi, 010h
jb short loc_4f3482
mov eax, dword ptr [eax]
loc_4f3482:
mov ecx, dword ptr [ecx + 014h]
add ecx, eax
cmp edi, ecx
jae short loc_4f3495
pop edi
mov eax, 1
pop esi
ret 4
loc_4f3495:
pop edi
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
