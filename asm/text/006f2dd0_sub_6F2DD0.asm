.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6F2DD0
public loc_6f2e20
public loc_6f2e26
.text segment byte public use32 'CODE'
_sub_6F2DD0:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
jl short loc_6f2e26
mov eax, dword ptr [ecx + 0F0h]
test eax, eax
je short loc_6f2e26
mov eax, esi
shl eax, 4
add eax, ecx
mov dword ptr [eax], 0FFFFFFFFh
mov byte ptr [eax + 4], 0
mov edx, dword ptr [ecx + 0F0h]
push edi
lea edi, [edx - 1]
cmp esi, edi
pop edi
jge short loc_6f2e20
shl edx, 4
lea edx, [edx + ecx*1 - 010h]
mov esi, dword ptr [edx]
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [edx + 8]
mov dword ptr [eax + 8], esi
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [eax + 0Ch], edx
loc_6f2e20:
dec dword ptr [ecx + 0F0h]
loc_6f2e26:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
