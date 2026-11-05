.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RtAnimInterpolatorAddSubInterpolator
public loc_7cdf0e
public loc_7cdf18
public loc_7cdf50
.text segment byte public use32 'CODE'
_RtAnimInterpolatorAddSubInterpolator:
push ecx
push ebx
push esi
mov ebx, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 014h]
xor esi, esi
mov dword ptr [esp + 0Ch], esi
cmp dword ptr [edi + 030h], esi
jne short loc_7cdf0e
mov eax, dword ptr [ebx + 034h]
mov dword ptr [esp + 0Ch], eax
loc_7cdf0e:
cmp dword ptr [edi + 02Ch], esi
jle short loc_7cdf50
push ebp
mov ebp, dword ptr [esp + 01Ch]
loc_7cdf18:
mov ecx, dword ptr [ebx + 024h]
mov eax, dword ptr [ebx + 034h]
imul ecx, esi
add eax, esi
imul eax, dword ptr [ebp + 024h]
lea edx, [ecx + ebx*1 + 04Ch]
push edx
mov edx, dword ptr [esp + 014h]
lea ecx, [eax + ebp*1 + 04Ch]
lea eax, [esi + edx*1]
push ecx
imul eax, dword ptr [edi + 024h]
lea ecx, [eax + edi*1 + 04Ch]
push ecx
call dword ptr [edi + 048h]
mov eax, dword ptr [edi + 02Ch]
add esp, 0Ch
inc esi
cmp esi, eax
jl short loc_7cdf18
pop ebp
loc_7cdf50:
pop edi
pop esi
mov eax, 1
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
