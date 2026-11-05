.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern sub_7cb390:near
extern unk_c978ac:byte
extern unk_c978d4:byte
extern unk_c978d8:byte
extern unk_c978dc:byte
public __rwD3D9SkinPrepareMatrix
public loc_7caa66
public loc_7caa89
public loc_7caaa0
public loc_7caac0
.text segment byte public use32 'CODE'
__rwD3D9SkinPrepareMatrix:
mov eax, dword ptr ds:[unk_c978d4]
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 0Ch]
cmp eax, esi
jne short loc_7caa66
mov ecx, dword ptr ds:[_RwEngineInstance]
xor eax, eax
mov ax, word ptr [ecx + 8]
mov ecx, dword ptr ds:[unk_c978d8]
cmp ecx, eax
jne short loc_7caa66
mov edx, dword ptr ds:[unk_c978dc]
mov eax, dword ptr [edi + 4]
cmp edx, eax
je short loc_7caac0
loc_7caa66:
mov eax, dword ptr [esp + 010h]
push esi
push eax
push edi
call near ptr sub_7cb390
mov eax, dword ptr [esi + 4]
xor edx, edx
add esp, 0Ch
xor ecx, ecx
cmp eax, edx
jle short loc_7caaa0
mov eax, dword ptr ds:[unk_c978ac]
push ebx
add eax, 01Ch
loc_7caa89:
mov dword ptr [eax - 010h], edx
mov dword ptr [eax], edx
mov dword ptr [eax + 010h], edx
mov dword ptr [eax + 020h], edx
mov ebx, dword ptr [esi + 4]
add eax, 040h
inc ecx
cmp ecx, ebx
jl short loc_7caa89
pop ebx
loc_7caaa0:
mov edx, dword ptr ds:[_RwEngineInstance]
xor ecx, ecx
mov dword ptr ds:[unk_c978d4], esi
mov cx, word ptr [edx + 8]
mov dword ptr ds:[unk_c978d8], ecx
mov eax, dword ptr [edi + 4]
mov dword ptr ds:[unk_c978dc], eax
loc_7caac0:
mov eax, dword ptr ds:[unk_c978ac]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
