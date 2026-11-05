.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_616CC0:near
public _sub_618680
public loc_618695
public loc_6186a4
public loc_6186b8
.text segment byte public use32 'CODE'
_sub_618680:
mov edx, dword ptr [ecx + 0Ch]
push ebx
push esi
xor eax, eax
test edx, edx
push edi
jle short loc_6186a4
mov esi, dword ptr [ecx + 010h]
mov edi, dword ptr [esp + 010h]
mov ecx, esi
loc_618695:
mov ebx, dword ptr [ecx]
cmp dword ptr [ebx + 8], edi
je short loc_6186b8
inc eax
add ecx, 4
cmp eax, edx
jl short loc_618695
loc_6186a4:
mov ecx, dword ptr [esp + 014h]
xor eax, eax
push ecx
mov ecx, eax
call near ptr dummy_616CC0
pop edi
pop esi
pop ebx
ret 8
loc_6186b8:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esi + eax*4]
push ecx
mov ecx, eax
call near ptr dummy_616CC0
pop edi
pop esi
pop ebx
ret 8
db 090h,090h,090h
.text ends
end
