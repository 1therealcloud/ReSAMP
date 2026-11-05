.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
public sub_730330
public loc_730360
public loc_730376
public loc_730380
public loc_730395
public loc_7303a8
.text segment byte public use32 'CODE'
sub_730330:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
cmp ebx, dword ptr [esi + 8]
je short loc_7303a8
lea eax, [ebx*4]
push ebp
push eax
call near ptr _Znwj
mov ecx, dword ptr [esi + 010h]
mov ebp, eax
add esp, 4
xor eax, eax
test ecx, ecx
jle short loc_730376
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_730360:
cmp eax, ebx
jge short loc_730376
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ecx + eax*4]
mov dword ptr [ebp + eax*4], edx
mov ecx, dword ptr [esi + 010h]
inc eax
cmp eax, ecx
jl short loc_730360
loc_730376:
cmp ebx, dword ptr [esi + 010h]
jge short loc_730395
push edi
mov edi, ebx
mov edi, edi
loc_730380:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esi + 010h]
inc edi
cmp edi, eax
jl short loc_730380
pop edi
loc_730395:
mov edx, dword ptr [esi + 014h]
push edx
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 014h], ebp
mov dword ptr [esi + 8], ebx
pop ebp
loc_7303a8:
pop esi
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
