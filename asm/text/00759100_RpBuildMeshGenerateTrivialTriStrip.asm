.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMeshHeaderCreate:near
public _RpBuildMeshGenerateTrivialTriStrip
public loc_759169
public loc_75919b
.text segment byte public use32 'CODE'
_RpBuildMeshGenerateTrivialTriStrip:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
mov esi, dword ptr [eax + 4]
mov ebx, dword ptr [eax + 8]
push edi
lea eax, [esi + esi*2]
lea ecx, [esi + esi*2]
lea edx, [eax + ecx*2]
lea edi, [edx + edx*1 + 010h]
push edi
call near ptr __rpMeshHeaderCreate
mov ecx, edi
mov edx, eax
mov ebp, ecx
mov eax, 0CDCDCDCDh
mov edi, edx
add esp, 4
shr ecx, 2
rep stosd
mov ecx, ebp
mov ebp, 3
and ecx, ebp
rep stosb
lea eax, [esi + esi*2]
mov word ptr [edx + 4], si
mov dword ptr [edx + 8], eax
xor edi, edi
lea eax, [esi + esi*2]
lea ecx, [edx + 010h]
dec esi
mov dword ptr [edx], 1
cmp esi, edi
mov word ptr [edx + 6], di
mov dword ptr [edx + 0Ch], edi
lea eax, [ecx + eax*4]
jl short loc_75919b
inc esi
loc_759169:
mov dword ptr [ecx], eax
mov dword ptr [ecx + 4], ebp
mov edi, dword ptr [ebx + 8]
add eax, 2
mov dword ptr [ecx + 8], edi
mov di, word ptr [ebx]
mov word ptr [eax - 2], di
mov di, word ptr [ebx + 2]
mov word ptr [eax], di
mov di, word ptr [ebx + 4]
add eax, 2
add ebx, 014h
add ecx, 0Ch
mov word ptr [eax], di
add eax, 2
dec esi
jne short loc_759169
loc_75919b:
pop edi
pop esi
pop ebp
mov eax, edx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
