.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern _vector___Xlen:near
public _vector___Buy
public loc_5ece6c
public loc_5ece80
.text segment byte public use32 'CODE'
_vector___Buy:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
xor ecx, ecx
cmp eax, ecx
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], ecx
jne short loc_5ece6c
xor al, al
pop esi
ret 4
loc_5ece6c:
cmp eax, 015555555h
jbe short loc_5ece80
mov ecx, esi
call near ptr _vector___Xlen
mov al, 1
pop esi
ret 4
loc_5ece80:
push edi
lea edi, [eax + eax*2]
shl edi, 2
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
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
