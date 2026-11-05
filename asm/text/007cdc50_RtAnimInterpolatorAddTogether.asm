.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RtAnimInterpolatorAddTogether
public loc_7cdc69
public loc_7cdc9a
.text segment byte public use32 'CODE'
_RtAnimInterpolatorAddTogether:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
xor esi, esi
mov eax, dword ptr [edi + 02Ch]
test eax, eax
jle short loc_7cdc9a
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
mov ebp, dword ptr [esp + 018h]
loc_7cdc69:
mov eax, dword ptr [ebx + 024h]
mov edx, dword ptr [ebp + 024h]
imul eax, esi
imul edx, esi
lea ecx, [eax + ebx*1 + 04Ch]
lea eax, [edx + ebp*1 + 04Ch]
push ecx
mov ecx, dword ptr [edi + 024h]
imul ecx, esi
push eax
lea edx, [ecx + edi*1 + 04Ch]
push edx
call dword ptr [edi + 048h]
mov eax, dword ptr [edi + 02Ch]
add esp, 0Ch
inc esi
cmp esi, eax
jl short loc_7cdc69
pop ebp
pop ebx
loc_7cdc9a:
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
