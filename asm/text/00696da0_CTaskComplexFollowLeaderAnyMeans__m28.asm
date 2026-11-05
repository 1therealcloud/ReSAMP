.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_696680:near
public CTaskComplexFollowLeaderAnyMeans__m28
public loc_696db0
public loc_696de3
.text segment byte public use32 'CODE'
CTaskComplexFollowLeaderAnyMeans__m28:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 010h]
test eax, eax
jne short loc_696db0
xor eax, eax
pop edi
ret 4
loc_696db0:
push esi
mov esi, dword ptr [edi + 8]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0391h
jne short loc_696de3
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
je short loc_696de3
mov edx, dword ptr [esp + 0Ch]
push edx
push 039Ah
mov ecx, edi
call near ptr sub_696680
mov esi, eax
loc_696de3:
mov eax, esi
pop esi
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
