.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_64cda0:near
public CTask_86F018__m20
public loc_64e370
public loc_64e381
.text segment byte public use32 'CODE'
CTask_86F018__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0CBh
je short loc_64e370
cmp eax, 0387h
jne short loc_64e381
mov byte ptr [esi + 01Ch], 1
loc_64e370:
push 0516h
mov ecx, esi
call near ptr sub_64cda0
pop edi
pop esi
ret 4
loc_64e381:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
