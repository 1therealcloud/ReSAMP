.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamReadInt32:near
extern _RwStreamReadReal:near
extern __rpUVAnimCustomDataStreamRead:near
public _RpUVAnimKeyFrameStreamRead
public loc_7cc897
public loc_7cc8a4
public loc_7cc8ae
public loc_7cc8c3
public loc_7cc909
.text segment byte public use32 'CODE'
_RpUVAnimKeyFrameStreamRead:
sub esp, 8
lea eax, [esp + 4]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 018h]
push edi
push 4
push eax
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_7cc897
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7cc897:
push esi
call near ptr __rpUVAnimCustomDataStreamRead
add esp, 4
test eax, eax
jne short loc_7cc8ae
loc_7cc8a4:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 8
ret
loc_7cc8ae:
mov edi, dword ptr [esp + 020h]
xor ebx, ebx
mov ebp, dword ptr [edi + 010h]
mov dword ptr [edi + 014h], eax
mov eax, dword ptr [edi + 4]
test eax, eax
jle short loc_7cc909
mov esi, ebp
loc_7cc8c3:
mov edx, dword ptr [esp + 01Ch]
lea ecx, [esi + 4]
push 01Ch
push ecx
push edx
call near ptr _RwStreamReadReal
add esp, 0Ch
test eax, eax
je short loc_7cc8a4
mov ecx, dword ptr [esp + 01Ch]
lea eax, [esp + 010h]
push 4
push eax
push ecx
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je short loc_7cc8a4
mov edx, dword ptr [esp + 010h]
add esi, 020h
shl edx, 5
add edx, ebp
inc ebx
mov dword ptr [esi - 020h], edx
mov eax, dword ptr [edi + 4]
cmp ebx, eax
jl short loc_7cc8c3
loc_7cc909:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
