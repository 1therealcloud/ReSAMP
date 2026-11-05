.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwStreamWriteInt32:near
extern unk_c9b8c8:byte
public _HAnimWrite
public loc_7c48fb
public loc_7c491e
public loc_7c494d
public loc_7c4963
public loc_7c497f
public loc_7c4989
public loc_7c49ca
public loc_7c49d2
public loc_7c49ea
.text segment byte public use32 'CODE'
_HAnimWrite:
push ecx
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 018h]
lea eax, [esp + 010h]
push 4
push eax
push edi
mov dword ptr [esp + 01Ch], 0100h
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c48fb
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7c48fb:
mov ecx, dword ptr [esp + 020h]
mov edx, dword ptr ds:[unk_c9b8c8]
push 4
lea esi, [edx + ecx*1]
push esi
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c491e
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7c491e:
mov esi, dword ptr [esi + 4]
xor ebx, ebx
cmp esi, ebx
je near ptr loc_7c49d2
test byte ptr [esi], 1
jne near ptr loc_7c49d2
lea ebp, [esi + 4]
push 4
push ebp
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c494d
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7c494d:
push 4
push esi
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c4963
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7c4963:
mov eax, dword ptr [esi + 020h]
push 4
add eax, 020h
push eax
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c497f
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7c497f:
mov eax, dword ptr [ebp]
mov esi, dword ptr [esi + 010h]
cmp eax, ebx
jle short loc_7c49ca
loc_7c4989:
push 4
push esi
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_7c49ea
lea ecx, [esi + 4]
push 4
push ecx
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_7c49ea
lea edx, [esi + 8]
push 4
push edx
push edi
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
je short loc_7c49ea
mov eax, dword ptr [ebp]
add esi, 010h
inc ebx
cmp ebx, eax
jl short loc_7c4989
loc_7c49ca:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_7c49d2:
lea eax, [esp + 018h]
push 4
push eax
push edi
mov dword ptr [esp + 024h], ebx
call near ptr _RwStreamWriteInt32
add esp, 0Ch
test eax, eax
jne short loc_7c49ca
loc_7c49ea:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
