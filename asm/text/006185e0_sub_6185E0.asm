.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_616C50:near
public _sub_6185E0
public loc_6185f5
public loc_618604
public loc_618606
public loc_618622
.text segment byte public use32 'CODE'
_sub_6185E0:
mov edx, dword ptr [ecx + 0Ch]
push ebx
push esi
xor eax, eax
test edx, edx
push edi
jle short loc_618604
mov esi, dword ptr [ecx + 010h]
mov edi, dword ptr [esp + 010h]
mov ecx, esi
loc_6185f5:
mov ebx, dword ptr [ecx]
cmp dword ptr [ebx + 8], edi
je short loc_618622
inc eax
add ecx, 4
cmp eax, edx
jl short loc_6185f5
loc_618604:
xor eax, eax
loc_618606:
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
push ecx
mov ecx, dword ptr [esp + 018h]
push edx
push ecx
mov ecx, eax
call near ptr _sub_616C50
pop edi
pop esi
pop ebx
ret 010h
loc_618622:
mov eax, dword ptr [esi + eax*4]
jmp short loc_618606
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
