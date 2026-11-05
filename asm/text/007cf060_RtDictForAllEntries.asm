.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSListGetBegin:near
extern __rwSListGetEnd:near
public _RtDictForAllEntries
public loc_7cf08d
public loc_7cf0a5
public loc_7cf0ac
.text segment byte public use32 'CODE'
_RtDictForAllEntries:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov eax, dword ptr [edi + 4]
push eax
call near ptr __rwSListGetEnd
mov ecx, dword ptr [edi + 4]
mov ebp, eax
push ecx
call near ptr __rwSListGetBegin
mov esi, eax
add esp, 8
cmp esi, ebp
je short loc_7cf0a5
mov edi, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 018h]
loc_7cf08d:
mov eax, dword ptr [esi]
push edi
push eax
add esi, 4
call ebx
add esp, 8
test eax, eax
je short loc_7cf0ac
cmp esi, ebp
jne short loc_7cf08d
mov edi, dword ptr [esp + 014h]
loc_7cf0a5:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
loc_7cf0ac:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
