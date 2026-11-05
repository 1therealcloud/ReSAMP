.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d0720:near
public sub_7d0690
public loc_7d06a3
public loc_7d06b6
.text segment byte public use32 'CODE'
sub_7d0690:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 014h]
test edi, edi
jbe short loc_7d06b6
push ebx
mov ebx, dword ptr [esp + 010h]
loc_7d06a3:
mov eax, dword ptr [esi]
push eax
push ebx
call near ptr sub_7d0720
add esp, 8
add esi, 4
dec edi
jne short loc_7d06a3
pop ebx
loc_7d06b6:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
