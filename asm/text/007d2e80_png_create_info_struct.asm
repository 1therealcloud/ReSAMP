.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7dead0:near
public png_create_info_struct
public loc_7d2e89
public loc_7d2eb4
.text segment byte public use32 'CODE'
png_create_info_struct:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_7d2e89
ret
loc_7d2e89:
mov ecx, dword ptr [eax + 01E8h]
mov edx, dword ptr [eax + 01ECh]
push ecx
push edx
push 2
call near ptr sub_7dead0
mov edx, eax
add esp, 0Ch
test edx, edx
je short loc_7d2eb4
push edi
mov ecx, 048h
xor eax, eax
mov edi, edx
rep stosd
pop edi
loc_7d2eb4:
mov eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
