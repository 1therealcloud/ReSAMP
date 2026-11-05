.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RtAnimInterpolatorBlend
public loc_7cdc09
public loc_7cdc3f
.text segment byte public use32 'CODE'
_RtAnimInterpolatorBlend:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
xor esi, esi
mov eax, dword ptr [edi + 02Ch]
test eax, eax
jle short loc_7cdc3f
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
mov ebp, dword ptr [esp + 018h]
loc_7cdc09:
mov ecx, dword ptr [ebx + 024h]
mov eax, dword ptr [esp + 020h]
imul ecx, esi
push eax
mov eax, dword ptr [ebp + 024h]
lea edx, [ecx + ebx*1 + 04Ch]
imul eax, esi
push edx
mov edx, dword ptr [edi + 024h]
imul edx, esi
lea ecx, [eax + ebp*1 + 04Ch]
lea eax, [edx + edi*1 + 04Ch]
push ecx
push eax
call dword ptr [edi + 040h]
mov eax, dword ptr [edi + 02Ch]
add esp, 010h
inc esi
cmp esi, eax
jl short loc_7cdc09
pop ebp
pop ebx
loc_7cdc3f:
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
