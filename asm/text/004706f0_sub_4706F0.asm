.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strcasecmp:near
public _sub_4706F0
public loc_470708
public loc_470725
public loc_47072f
.text segment byte public use32 'CODE'
_sub_4706F0:
push ebx
push ebp
push esi
mov ebx, ecx
xor esi, esi
cmp word ptr [ebx + 0A44h], si
push edi
jbe short loc_470725
mov ebp, dword ptr [esp + 014h]
lea edi, [ebx + 8]
loc_470708:
push ebp
push edi
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_47072f
movzx eax, word ptr [ebx + 0A44h]
inc esi
add edi, 020h
cmp esi, eax
jl short loc_470708
loc_470725:
pop edi
pop esi
pop ebp
or eax, 0FFFFFFFFh
pop ebx
ret 4
loc_47072f:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
