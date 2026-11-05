.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_63a040
public loc_63a057
public loc_63a079
.text segment byte public use32 'CODE'
sub_63a040:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
xor edx, edx
test eax, eax
mov dword ptr [ecx], eax
jle short loc_63a079
push ebx
push ebp
lea eax, [ecx + 4]
sub esi, ecx
push edi
loc_63a057:
lea edi, [esi + eax*1]
mov ebp, dword ptr [edi]
mov ebx, eax
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edi + 4]
mov dword ptr [ebx + 4], ebp
mov edi, dword ptr [edi + 8]
mov dword ptr [ebx + 8], edi
mov edi, dword ptr [ecx]
inc edx
add eax, 0Ch
cmp edx, edi
jl short loc_63a057
pop edi
pop ebp
pop ebx
loc_63a079:
pop esi
ret 4
db 090h,090h,090h
.text ends
end
