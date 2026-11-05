.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6533e0:near
public CTaskComplexEvasiveStep__m20
public loc_65351d
public loc_65352e
.text segment byte public use32 'CODE'
CTaskComplexEvasiveStep__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 01F5h
je short loc_65351d
cmp eax, 0386h
jne short loc_65352e
push 01F5h
mov ecx, esi
call near ptr sub_6533e0
pop edi
pop esi
ret 4
loc_65351d:
push 0516h
mov ecx, esi
call near ptr sub_6533e0
pop edi
pop esi
ret 4
loc_65352e:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
