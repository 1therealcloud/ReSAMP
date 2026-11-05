.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_655390:near
public CTask_86F390__m20
public loc_65779d
public loc_6577ae
.text segment byte public use32 'CODE'
CTask_86F390__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0D3h
je short loc_65779d
cmp eax, 019Bh
jne short loc_6577ae
push 0D3h
mov ecx, esi
call near ptr sub_655390
pop edi
pop esi
ret 4
loc_65779d:
push 0516h
mov ecx, esi
call near ptr sub_655390
pop edi
pop esi
ret 4
loc_6577ae:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
