.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamReadInt32:near
extern _RwStreamReadReal:near
public _RpHAnimKeyFrameStreamRead
public loc_7c64d6
public loc_7c6526
public loc_7c652d
.text segment byte public use32 'CODE'
_RpHAnimKeyFrameStreamRead:
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
mov eax, dword ptr [ebx + 4]
mov ebp, dword ptr [ebx + 010h]
push edi
xor edi, edi
test eax, eax
jle short loc_7c6526
mov esi, ebp
loc_7c64d6:
mov ecx, dword ptr [esp + 014h]
lea eax, [esi + 4]
push 020h
push eax
push ecx
call near ptr _RwStreamReadReal
add esp, 0Ch
test eax, eax
je short loc_7c652d
mov eax, dword ptr [esp + 014h]
lea edx, [esp + 018h]
push 4
push edx
push eax
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je short loc_7c652d
mov eax, 038E38E39h
add esi, 024h
mul dword ptr [esp + 018h]
shr edx, 3
inc edi
lea ecx, [edx + edx*8]
lea edx, [ebp + ecx*4]
mov dword ptr [esi - 024h], edx
mov eax, dword ptr [ebx + 4]
cmp edi, eax
jl short loc_7c64d6
loc_7c6526:
pop edi
pop esi
mov eax, ebx
pop ebp
pop ebx
ret
loc_7c652d:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
