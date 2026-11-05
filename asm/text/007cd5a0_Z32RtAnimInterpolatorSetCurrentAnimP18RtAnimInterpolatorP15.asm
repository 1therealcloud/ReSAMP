.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z32RtAnimInterpolatorSetCurrentAnimP18RtAnimInterpolatorP15RtAnimAnimation
public loc_7cd5e0
public loc_7cd613
public loc_7cd62a
public loc_7cd643
.text segment byte public use32 'CODE'
_Z32RtAnimInterpolatorSetCurrentAnimP18RtAnimInterpolatorP15RtAnimAnimation:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
xor edi, edi
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], edi
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 024h], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esi + 028h], edx
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [esi + 03Ch], ecx
mov edx, dword ptr [eax + 010h]
mov dword ptr [esi + 040h], edx
mov ecx, dword ptr [eax + 014h]
mov dword ptr [esi + 044h], ecx
mov ecx, dword ptr [esi + 02Ch]
mov edx, dword ptr [eax + 018h]
cmp ecx, edi
mov dword ptr [esi + 048h], edx
jle short loc_7cd613
loc_7cd5e0:
mov eax, dword ptr [esi + 028h]
add ecx, edi
imul ecx, eax
imul eax, edi
mov edx, dword ptr [ebx + 010h]
mov ebp, dword ptr [ebx + 014h]
push ebp
add ecx, edx
push 0
add eax, edx
push ecx
push eax
mov eax, dword ptr [esi + 024h]
imul eax, edi
lea ecx, [eax + esi*1 + 04Ch]
push ecx
call dword ptr [esi + 044h]
mov ecx, dword ptr [esi + 02Ch]
add esp, 014h
inc edi
cmp edi, ecx
jl short loc_7cd5e0
loc_7cd613:
mov edi, dword ptr [esi + 02Ch]
mov eax, dword ptr [esi + 028h]
imul eax, edi
mov edx, dword ptr [ebx + 010h]
xor ebp, ebp
add eax, edx
lea ecx, [esi + 04Ch]
test edi, edi
jle short loc_7cd643
loc_7cd62a:
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], eax
mov edi, dword ptr [esi + 024h]
add ecx, edi
mov edi, dword ptr [esi + 028h]
add edx, edi
add eax, edi
mov edi, dword ptr [esi + 02Ch]
inc ebp
cmp ebp, edi
jl short loc_7cd62a
loc_7cd643:
mov edx, dword ptr [esi + 02Ch]
mov eax, dword ptr [ebx + 010h]
imul edx, dword ptr [esi + 028h]
pop edi
lea ecx, [eax + edx*2]
mov eax, 1
mov dword ptr [esi + 8], ecx
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h
.text ends
end
