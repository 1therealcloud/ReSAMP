.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
public sub_730020
public loc_730050
public loc_730066
public loc_730070
public loc_730085
public loc_730098
.text segment byte public use32 'CODE'
sub_730020:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
cmp ebx, dword ptr [esi + 0Ch]
je short loc_730098
lea eax, [ebx*4]
push ebp
push eax
call near ptr _Znwj
mov ecx, dword ptr [esi + 014h]
mov ebp, eax
add esp, 4
xor eax, eax
test ecx, ecx
jle short loc_730066
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_730050:
cmp eax, ebx
jge short loc_730066
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [ecx + eax*4]
mov dword ptr [ebp + eax*4], edx
mov ecx, dword ptr [esi + 014h]
inc eax
cmp eax, ecx
jl short loc_730050
loc_730066:
cmp ebx, dword ptr [esi + 014h]
jge short loc_730085
push edi
mov edi, ebx
mov edi, edi
loc_730070:
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esi + 014h]
inc edi
cmp edi, eax
jl short loc_730070
pop edi
loc_730085:
mov edx, dword ptr [esi + 018h]
push edx
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 018h], ebp
mov dword ptr [esi + 0Ch], ebx
pop ebp
loc_730098:
pop esi
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
