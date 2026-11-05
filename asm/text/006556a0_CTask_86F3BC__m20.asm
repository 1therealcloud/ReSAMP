.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_655570:near
public CTask_86F3BC__m20
public loc_6556cd
public loc_6556de
.text segment byte public use32 'CODE'
CTask_86F3BC__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 019Ch
je short loc_6556cd
cmp eax, 0386h
jne short loc_6556de
push 019Ch
mov ecx, esi
call near ptr sub_655570
pop edi
pop esi
ret 4
loc_6556cd:
push 0516h
mov ecx, esi
call near ptr sub_655570
pop edi
pop esi
ret 4
loc_6556de:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
