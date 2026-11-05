.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97b4c:byte
public _RwTexDictionaryForAllTexDictionaries
public loc_7f3791
public loc_7f37a7
.text segment byte public use32 'CODE'
_RwTexDictionaryForAllTexDictionaries:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
push ebx
push ebp
push esi
push edi
lea edi, [ecx + eax*1]
mov eax, dword ptr [ecx + eax*1]
cmp eax, edi
je short loc_7f37a7
mov ebx, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 014h]
loc_7f3791:
mov esi, dword ptr [eax]
add eax, -010h
push ebx
push eax
call ebp
add esp, 8
test eax, eax
je short loc_7f37a7
cmp esi, edi
mov eax, esi
jne short loc_7f3791
loc_7f37a7:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
