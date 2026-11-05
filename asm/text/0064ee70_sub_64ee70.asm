.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_64ee70
public loc_64eeaf
.text segment byte public use32 'CODE'
sub_64ee70:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
push edi
mov edi, dword ptr [esp + 010h]
push edi
mov ecx, esi
call dword ptr [eax + 094h]
test al, al
jne short loc_64eeaf
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 084h]
test al, al
jne short loc_64eeaf
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 08Ch]
test al, al
jne short loc_64eeaf
pop edi
mov eax, 1
pop esi
ret
loc_64eeaf:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
