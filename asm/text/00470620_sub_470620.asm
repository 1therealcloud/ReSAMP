.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_470620
public loc_470630
public loc_47063c
public loc_47064c
.text segment byte public use32 'CODE'
sub_470620:
push esi
mov esi, dword ptr [esp + 8]
mov eax, ecx
mov ecx, dword ptr [esp + 0Ch]
push edi
xor edx, edx
mov edi, edi
loc_470630:
cmp dword ptr [eax], esi
jne short loc_47063c
movzx edi, word ptr [eax + 8]
cmp edi, ecx
je short loc_47064c
loc_47063c:
inc edx
add eax, 0Ch
cmp edx, 04Bh
jb short loc_470630
pop edi
xor al, al
pop esi
ret 8
loc_47064c:
pop edi
mov al, 1
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
