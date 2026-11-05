.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znaj:near
public _CPool_CCollisionFile__constructor
public loc_410fb5
public loc_410fd4
.text segment byte public use32 'CODE'
_CPool_CCollisionFile__constructor:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, edi
imul eax, eax, 02Ch
push eax
mov esi, ecx
call near ptr _Znaj
push edi
mov dword ptr [esi], eax
call near ptr _Znaj
mov dword ptr [esi + 4], eax
add esp, 8
xor eax, eax
test edi, edi
mov byte ptr [esi + 010h], 1
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], 0FFFFFFFFh
jle short loc_410fd4
loc_410fb5:
mov ecx, dword ptr [esi + 4]
mov dl, byte ptr [eax + ecx*1]
add ecx, eax
or dl, 080h
mov byte ptr [ecx], dl
mov edx, dword ptr [esi + 4]
lea ecx, [eax + edx*1]
mov dl, byte ptr [ecx]
and dl, 080h
inc eax
cmp eax, edi
mov byte ptr [ecx], dl
jl short loc_410fb5
loc_410fd4:
pop edi
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
