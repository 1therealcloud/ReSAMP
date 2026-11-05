.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5c00c0:near
public sub_5c0230
public loc_5c0246
public loc_5c0263
public loc_5c026d
.text segment byte public use32 'CODE'
sub_5c0230:
push esi
mov esi, dword ptr [ecx]
test esi, esi
je short loc_5c026d
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [esp + 01Ch]
push edi
mov edi, dword ptr [esp + 018h]
loc_5c0246:
mov eax, dword ptr [esp + 014h]
cmp dword ptr [esi + 8], eax
jne short loc_5c0263
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 024h]
push ecx
push edx
push ebp
push ebx
push edi
mov ecx, esi
call near ptr sub_5c00c0
loc_5c0263:
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_5c0246
pop edi
pop ebp
pop ebx
loc_5c026d:
mov al, 1
pop esi
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
