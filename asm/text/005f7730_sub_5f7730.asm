.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f7730
public loc_5f7740
public loc_5f7752
.text segment byte public use32 'CODE'
sub_5f7730:
push esi
mov esi, dword ptr [esp + 8]
push edi
add esi, 4
mov edi, 8
mov edi, edi
loc_5f7740:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5f7752
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi], 0
loc_5f7752:
add esi, 014h
dec edi
jne short loc_5f7740
pop edi
pop esi
ret 4
db 090h,090h,090h
.text ends
end
