.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_80be60
public loc_80be81
public loc_80be98
public loc_80be9c
.text segment byte public use32 'CODE'
sub_80be60:
mov ecx, dword ptr [esp + 4]
push ebp
xor ebp, ebp
test ecx, ecx
je short loc_80be98
mov eax, dword ptr [esp + 0Ch]
test eax, eax
jle short loc_80be9c
push ebx
push esi
push edi
lea ebx, [eax - 1]
lea esi, [ecx + 01Ch]
mov edi, 010h
loc_80be81:
mov eax, dword ptr [esi]
push ebx
push eax
call near ptr sub_80be60
add esp, 8
add ebp, eax
add esi, 4
dec edi
jne short loc_80be81
pop edi
pop esi
pop ebx
loc_80be98:
mov eax, ebp
pop ebp
ret
loc_80be9c:
mov eax, 1
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
