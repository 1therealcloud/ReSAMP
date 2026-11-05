.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_631990:near
public CTask_86DFC4__m20
public loc_631a9d
public loc_631aae
.text segment byte public use32 'CODE'
CTask_86DFC4__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0E0h
je short loc_631a9d
cmp eax, 0386h
jne short loc_631aae
push 0E0h
mov ecx, esi
call near ptr dummy_631990
pop edi
pop esi
ret 4
loc_631a9d:
push 0516h
mov ecx, esi
call near ptr dummy_631990
pop edi
pop esi
ret 4
loc_631aae:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
