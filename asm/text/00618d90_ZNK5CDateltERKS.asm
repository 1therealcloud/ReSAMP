.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK5CDateltERKS_
public loc_618dd7
public loc_618ddd
.text segment byte public use32 'CODE'
_ZNK5CDateltERKS_:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx + 014h]
push esi
mov esi, dword ptr [eax + 014h]
cmp edx, esi
jb short loc_618dd7
jne short loc_618ddd
mov edx, dword ptr [ecx + 010h]
mov esi, dword ptr [eax + 010h]
cmp edx, esi
jb short loc_618dd7
jne short loc_618ddd
mov edx, dword ptr [ecx + 0Ch]
mov esi, dword ptr [eax + 0Ch]
cmp edx, esi
jb short loc_618dd7
jne short loc_618ddd
mov edx, dword ptr [ecx + 8]
mov esi, dword ptr [eax + 8]
cmp edx, esi
jb short loc_618dd7
jne short loc_618ddd
mov edx, dword ptr [ecx + 4]
mov esi, dword ptr [eax + 4]
cmp edx, esi
jb short loc_618dd7
jne short loc_618ddd
mov ecx, dword ptr [ecx]
cmp ecx, dword ptr [eax]
jae short loc_618ddd
loc_618dd7:
mov al, 1
pop esi
ret 4
loc_618ddd:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
