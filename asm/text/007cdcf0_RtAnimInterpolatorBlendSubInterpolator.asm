.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RtAnimInterpolatorBlendSubInterpolator
public loc_7cdd3d
public loc_7cdd45
public loc_7cdd8d
public loc_7cddc9
public loc_7cde04
public loc_7cde43
public loc_7cde71
public loc_7cdeac
public loc_7cdee1
.text segment byte public use32 'CODE'
_RtAnimInterpolatorBlendSubInterpolator:
push ebx
mov ebx, dword ptr [esp + 8]
mov eax, 1
push ebp
mov ecx, dword ptr [ebx + 030h]
mov ebp, dword ptr [esp + 010h]
push esi
cmp ecx, eax
push edi
jne near ptr loc_7cdd8d
mov edi, dword ptr [ebx + 034h]
mov eax, dword ptr [ebx + 02Ch]
mov edx, dword ptr [ebp + 034h]
mov ecx, dword ptr [esp + 01Ch]
add eax, edi
cmp edi, eax
jge near ptr loc_7cdee1
mov eax, dword ptr [ecx + 034h]
mov esi, edi
sub esi, edx
sub edx, eax
mov eax, dword ptr [ebp + 034h]
mov dword ptr [esp + 014h], edx
mov edx, edi
sub eax, edx
mov dword ptr [esp + 018h], eax
jmp short loc_7cdd45
loc_7cdd3d:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
loc_7cdd45:
mov edx, dword ptr [esp + 020h]
add eax, esi
push edx
mov edx, dword ptr [esp + 018h]
add edx, esi
imul eax, dword ptr [ebx + 024h]
imul edx, dword ptr [ecx + 024h]
lea ecx, [edx + ecx*1 + 04Ch]
mov edx, dword ptr [ebp + 024h]
imul edx, esi
push ecx
lea ecx, [edx + ebp*1 + 04Ch]
lea edx, [eax + ebx*1 + 04Ch]
push ecx
push edx
call dword ptr [ebx + 040h]
mov eax, dword ptr [ebx + 02Ch]
mov edx, dword ptr [ebx + 034h]
add esp, 010h
inc edi
add eax, edx
inc esi
cmp edi, eax
jl short loc_7cdd3d
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
loc_7cdd8d:
mov ecx, dword ptr [ebp + 030h]
lea edi, [ebx + 04Ch]
cmp ecx, eax
jne near ptr loc_7cde43
mov ecx, dword ptr [ebp + 034h]
mov edx, dword ptr [esp + 01Ch]
imul ecx, dword ptr [ebx + 024h]
mov eax, ecx
lea esi, [edx + 04Ch]
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebp + 034h]
mov ecx, dword ptr [ebp + 02Ch]
mov esi, eax
add ecx, eax
cmp esi, ecx
jge short loc_7cde04
mov edi, dword ptr [esp + 020h]
loc_7cddc9:
mov ecx, dword ptr [edx + 024h]
push edi
imul ecx, esi
lea edx, [ecx + edx*1 + 04Ch]
mov ecx, esi
sub ecx, eax
mov eax, dword ptr [ebx + 024h]
imul ecx, dword ptr [ebp + 024h]
imul eax, esi
push edx
lea edx, [ecx + ebp*1 + 04Ch]
lea ecx, [eax + ebx*1 + 04Ch]
push edx
push ecx
call dword ptr [ebx + 040h]
mov eax, dword ptr [ebp + 034h]
mov edx, dword ptr [ebp + 02Ch]
add esp, 010h
inc esi
add edx, eax
cmp esi, edx
mov edx, dword ptr [esp + 01Ch]
jl short loc_7cddc9
loc_7cde04:
mov esi, dword ptr [ebp + 034h]
mov ebp, dword ptr [ebp + 02Ch]
mov ecx, dword ptr [ebx + 02Ch]
mov edi, dword ptr [ebx + 024h]
sub ecx, ebp
lea eax, [esi + ebp*1]
sub ecx, esi
mov esi, dword ptr [edx + 024h]
imul esi, eax
imul eax, edi
imul ecx, edi
lea edi, [eax + ebx*1 + 04Ch]
mov eax, ecx
lea esi, [esi + edx*1 + 04Ch]
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, 1
and ecx, 3
rep movsb
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7cde43:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ebx + 024h]
lea esi, [ebp + 04Ch]
imul ecx, dword ptr [eax + 034h]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [eax + 034h]
mov edx, dword ptr [eax + 02Ch]
mov esi, ecx
add edx, ecx
cmp esi, edx
jge short loc_7cdeac
mov edi, dword ptr [esp + 020h]
loc_7cde71:
mov edx, esi
push edi
sub edx, ecx
mov ecx, dword ptr [ebp + 024h]
imul edx, dword ptr [eax + 024h]
imul ecx, esi
lea eax, [edx + eax*1 + 04Ch]
lea edx, [ecx + ebp*1 + 04Ch]
push eax
mov eax, dword ptr [ebx + 024h]
imul eax, esi
push edx
lea ecx, [eax + ebx*1 + 04Ch]
push ecx
call dword ptr [ebx + 040h]
mov eax, dword ptr [esp + 02Ch]
add esp, 010h
inc esi
mov ecx, dword ptr [eax + 034h]
mov edx, dword ptr [eax + 02Ch]
add edx, ecx
cmp esi, edx
jl short loc_7cde71
loc_7cdeac:
mov esi, dword ptr [eax + 034h]
mov eax, dword ptr [eax + 02Ch]
mov ecx, dword ptr [ebx + 02Ch]
mov edi, dword ptr [ebx + 024h]
lea edx, [eax + esi*1]
sub ecx, eax
mov eax, dword ptr [ebp + 024h]
sub ecx, esi
imul eax, edx
imul edx, edi
imul ecx, edi
lea edi, [edx + ebx*1 + 04Ch]
mov edx, ecx
lea esi, [eax + ebp*1 + 04Ch]
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
loc_7cdee1:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
