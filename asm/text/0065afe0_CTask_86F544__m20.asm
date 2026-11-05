.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern dummy_65A110:near
public CTask_86F544__m20
public loc_65b024
public loc_65b03a
.text segment byte public use32 'CODE'
CTask_86F544__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 019Dh
je short loc_65b024
cmp eax, 0386h
jne short loc_65b03a
push edi
push edi
push edi
push 03F800000h
push edi
mov edi, dword ptr [esp + 020h]
push 045h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
push edi
push 019Dh
mov ecx, esi
call near ptr dummy_65A110
pop edi
pop esi
ret 4
loc_65b024:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0516h
mov ecx, esi
call near ptr dummy_65A110
pop edi
pop esi
ret 4
loc_65b03a:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
