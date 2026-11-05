.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d2be0:near
extern sub_7d2e30:near
public sub_7daa50
public loc_7daa7b
.text segment byte public use32 'CODE'
sub_7daa50:
push esi
push edi
mov edi, dword ptr [esp + 010h]
test edi, edi
je short loc_7daa7b
mov esi, dword ptr [esp + 014h]
test esi, esi
jbe short loc_7daa7b
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
push edi
push ebx
call near ptr sub_7d2e30
push esi
push edi
push ebx
call near ptr sub_7d2be0
add esp, 018h
pop ebx
loc_7daa7b:
pop edi
pop esi
ret
db 090h,090h
.text ends
end
