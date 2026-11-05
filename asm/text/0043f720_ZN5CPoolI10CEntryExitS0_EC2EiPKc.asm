.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znaj:near
public _ZN5CPoolI10CEntryExitS0_EC2EiPKc
public loc_43f755
public loc_43f774
.text segment byte public use32 'CODE'
_ZN5CPoolI10CEntryExitS0_EC2EiPKc:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, edi
imul eax, eax, 03Ch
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
jle short loc_43f774
loc_43f755:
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
jl short loc_43f755
loc_43f774:
pop edi
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
