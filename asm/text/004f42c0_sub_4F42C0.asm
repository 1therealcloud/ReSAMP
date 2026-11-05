.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Vector___Xlen:near
extern _Znwj:near
public _sub_4F42C0
public loc_4f42dc
public loc_4f42f0
.text segment byte public use32 'CODE'
_sub_4F42C0:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
xor ecx, ecx
cmp eax, ecx
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], ecx
jne short loc_4f42dc
xor al, al
pop esi
ret 4
loc_4f42dc:
cmp eax, 03FFFFFFFh
jbe short loc_4f42f0
mov ecx, esi
call near ptr _Vector___Xlen
mov al, 1
pop esi
ret 4
loc_4f42f0:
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
