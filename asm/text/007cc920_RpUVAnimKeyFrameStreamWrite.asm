.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern _RwStreamWriteReal:near
extern __rpUVAnimCustomDataStreamWrite:near
public _RpUVAnimKeyFrameStreamWrite
public loc_7cc94d
public loc_7cc962
public loc_7cc96c
public loc_7cc97a
public loc_7cc9bb
.text segment byte public use32 'CODE'
_RpUVAnimKeyFrameStreamWrite:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
push esi
push edi
lea eax, [esp + 010h]
push 4
xor edi, edi
push eax
push ebx
mov dword ptr [esp + 01Ch], edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7cc94d
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7cc94d:
mov ebp, dword ptr [esp + 01Ch]
push ebx
mov ecx, dword ptr [ebp + 014h]
push ecx
call near ptr __rpUVAnimCustomDataStreamWrite
add esp, 8
test eax, eax
jne short loc_7cc96c
loc_7cc962:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 8
ret
loc_7cc96c:
mov eax, dword ptr [ebp + 4]
mov esi, dword ptr [ebp + 010h]
cmp eax, edi
mov dword ptr [esp + 020h], esi
jle short loc_7cc9bb
loc_7cc97a:
lea edx, [esi + 4]
push 01Ch
push edx
push ebx
call near ptr _RwStreamWriteReal
add esp, 0Ch
test eax, eax
je short loc_7cc962
mov eax, dword ptr [esi]
mov edx, dword ptr [esp + 020h]
sub eax, edx
lea ecx, [esp + 014h]
push 4
push ecx
sar eax, 5
push ebx
mov dword ptr [esp + 020h], eax
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_7cc962
mov eax, dword ptr [ebp + 4]
inc edi
add esi, 020h
cmp edi, eax
jl short loc_7cc97a
loc_7cc9bb:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
