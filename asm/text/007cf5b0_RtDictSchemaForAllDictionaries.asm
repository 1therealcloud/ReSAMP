.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSListGetBegin:near
extern __rwSListGetEnd:near
public _RtDictSchemaForAllDictionaries
public loc_7cf5dd
public loc_7cf5f1
.text segment byte public use32 'CODE'
_RtDictSchemaForAllDictionaries:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov eax, dword ptr [esi + 010h]
push eax
call near ptr __rwSListGetEnd
mov ecx, dword ptr [esi + 010h]
mov ebp, eax
push ecx
call near ptr __rwSListGetBegin
mov esi, eax
add esp, 8
cmp esi, ebp
je short loc_7cf5f1
mov edi, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 018h]
loc_7cf5dd:
mov eax, dword ptr [esi]
push edi
push eax
add esi, 4
call ebx
add esp, 8
test eax, eax
je short loc_7cf5f1
cmp esi, ebp
jne short loc_7cf5dd
loc_7cf5f1:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
