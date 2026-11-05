.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_678bd0:near
public CTask_870480__m20
public loc_67cc06
.text segment byte public use32 'CODE'
CTask_870480__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0CFh
jne short loc_67cc06
push 0516h
mov ecx, esi
call near ptr sub_678bd0
pop edi
pop esi
ret 4
loc_67cc06:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h
.text ends
end
