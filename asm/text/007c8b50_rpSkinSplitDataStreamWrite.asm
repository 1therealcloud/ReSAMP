.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
public __rpSkinSplitDataStreamWrite
public loc_7c8b74
public loc_7c8b8c
public loc_7c8ba4
public loc_7c8bd2
.text segment byte public use32 'CODE'
__rpSkinSplitDataStreamWrite:
mov eax, dword ptr [esp + 8]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
lea esi, [eax + 024h]
push 4
push esi
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c8b74
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7c8b74:
lea ebp, [esi + 4]
push 4
push ebp
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c8b8c
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7c8b8c:
lea ebx, [esi + 8]
push 4
push ebx
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c8ba4
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7c8ba4:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax + 028h]
test ecx, ecx
jbe short loc_7c8bd2
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ebx]
add ecx, edx
mov edx, dword ptr [eax]
lea eax, [edx + ecx*2]
push eax
mov eax, dword ptr [esi + 0Ch]
push eax
push edi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test eax, eax
jne short loc_7c8bd2
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7c8bd2:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
