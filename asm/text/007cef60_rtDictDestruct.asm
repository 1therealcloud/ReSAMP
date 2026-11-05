.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSListDestroy:near
extern __rwSListGetBegin:near
extern __rwSListGetEnd:near
public __rtDictDestruct
public loc_7cef84
public loc_7cef96
.text segment byte public use32 'CODE'
__rtDictDestruct:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi + 4]
push eax
call near ptr __rwSListGetEnd
mov ecx, dword ptr [edi + 4]
mov ebx, eax
push ecx
call near ptr __rwSListGetBegin
mov esi, eax
add esp, 8
cmp esi, ebx
je short loc_7cef96
loc_7cef84:
mov eax, dword ptr [esi]
mov edx, dword ptr [edi]
push eax
add esi, 4
call dword ptr [edx + 01Ch]
add esp, 4
cmp esi, ebx
jne short loc_7cef84
loc_7cef96:
mov eax, dword ptr [edi + 4]
push eax
call near ptr __rwSListDestroy
add esp, 4
mov eax, 1
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
