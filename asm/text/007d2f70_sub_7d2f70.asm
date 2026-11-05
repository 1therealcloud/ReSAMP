.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7dea80:near
extern sub_7deb60:near
public sub_7d2f70
public loc_7d2f97
.text segment byte public use32 'CODE'
sub_7d2f70:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push edi
cmp eax, 0120h
mov edi, dword ptr [esi]
jae short loc_7d2f97
push edi
call near ptr sub_7deb60
push 2
call near ptr sub_7dea80
mov edi, eax
add esp, 8
mov dword ptr [esi], edi
loc_7d2f97:
mov ecx, 048h
xor eax, eax
rep stosd
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
