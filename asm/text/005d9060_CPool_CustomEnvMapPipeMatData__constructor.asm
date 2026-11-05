.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public _CPool_CustomEnvMapPipeMatData__constructor
public loc_5d9096
public loc_5d90b5
.text segment byte public use32 'CODE'
_CPool_CustomEnvMapPipeMatData__constructor:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea eax, [edi + edi*2]
shl eax, 2
push eax
mov esi, ecx
call near ptr _Znwj
push edi
mov dword ptr [esi], eax
call near ptr _Znwj
mov dword ptr [esi + 4], eax
add esp, 8
xor eax, eax
test edi, edi
mov byte ptr [esi + 010h], 1
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], 0FFFFFFFFh
jle short loc_5d90b5
loc_5d9096:
mov ecx, dword ptr [esi + 4]
mov dl, byte ptr [ecx + eax*1]
add ecx, eax
or dl, 080h
mov byte ptr [ecx], dl
mov edx, dword ptr [esi + 4]
lea ecx, [edx + eax*1]
mov dl, byte ptr [ecx]
and dl, 080h
inc eax
cmp eax, edi
mov byte ptr [ecx], dl
jl short loc_5d9096
loc_5d90b5:
pop edi
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h
.text ends
end
