.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern sub_80c5a0:near
extern unk_8e26e0:byte
public _RwPalQuantTerm
public loc_80c549
public loc_80c561
public loc_80c579
.text segment byte public use32 'CODE'
_RwPalQuantTerm:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [edi + 04000h]
test esi, esi
mov dword ptr [esp + 0Ch], esi
je short loc_80c579
push ebp
mov ebp, dword ptr ds:[unk_8e26e0]
test ebp, ebp
jle short loc_80c561
push ebx
dec ebp
add esi, 01Ch
mov ebx, 010h
loc_80c549:
mov eax, dword ptr [esi]
push ebp
push eax
push edi
call near ptr sub_80c5a0
add esp, 0Ch
add esi, 4
dec ebx
jne short loc_80c549
mov esi, dword ptr [esp + 014h]
pop ebx
loc_80c561:
mov ecx, dword ptr [edi + 04004h]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
push ecx
call dword ptr [edx + 0148h]
add esp, 8
pop ebp
loc_80c579:
mov eax, dword ptr [edi + 04004h]
mov dword ptr [edi + 04000h], 0
pop edi
pop esi
mov dword ptr [esp + 4], eax
jmp near ptr _RwFreeListDestroy
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
