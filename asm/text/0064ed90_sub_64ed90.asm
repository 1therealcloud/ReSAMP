.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_64ed90
public loc_64edba
.text segment byte public use32 'CODE'
sub_64ed90:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
push edi
mov edi, dword ptr [esp + 010h]
push edi
mov ecx, esi
call dword ptr [eax + 07Ch]
test al, al
jne short loc_64edba
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 084h]
test al, al
jne short loc_64edba
pop edi
xor eax, eax
pop esi
ret
loc_64edba:
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
