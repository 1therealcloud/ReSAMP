.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_5ecbb0:near
public _sub_5ECDF0
public loc_5ece0c
public loc_5ece20
.text segment byte public use32 'CODE'
_sub_5ECDF0:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
xor ecx, ecx
cmp eax, ecx
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], ecx
jne short loc_5ece0c
xor al, al
pop esi
ret 4
loc_5ece0c:
cmp eax, 03FFFFFFFh
jbe short loc_5ece20
mov ecx, esi
call near ptr sub_5ecbb0
mov al, 1
pop esi
ret 4
loc_5ece20:
push edi
lea edi, [eax*4]
push edi
call near ptr _Znwj
add edi, eax
add esp, 4
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
