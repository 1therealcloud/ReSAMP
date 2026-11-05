.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern recv:near
public _ZN10CNetworkPC9RecvBytesEiPvm
public loc_59cd25
public loc_59cd3d
.text segment byte public use32 'CODE'
_ZN10CNetworkPC9RecvBytesEiPvm:
push ebx
push esi
mov esi, dword ptr [esp + 014h]
xor eax, eax
test esi, esi
push edi
jle short loc_59cd3d
mov ebx, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 014h]
loc_59cd25:
push 0
push esi
push edi
push ebx
call near ptr recv
test eax, eax
jl short loc_59cd3d
je short loc_59cd3d
sub esi, eax
add edi, eax
test esi, esi
jg short loc_59cd25
loc_59cd3d:
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
