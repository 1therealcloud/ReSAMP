.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_7304B0:near
public _sub_730B30
public loc_730b40
public loc_730b53
.text segment byte public use32 'CODE'
_sub_730B30:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
cmp eax, dword ptr [esi]
jl short loc_730b53
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_730b40:
mov ecx, dword ptr [esi]
shl ecx, 1
push ecx
mov ecx, esi
call near ptr _sub_7304B0
mov edx, dword ptr [esi + 4]
cmp edx, dword ptr [esi]
jge short loc_730b40
loc_730b53:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + eax*4], edx
inc dword ptr [esi + 4]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
