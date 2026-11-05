.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9259c:byte
extern unk_c925a8:byte
public _WorldDeInitAtomicExt
public loc_7509ca
public loc_750a16
public loc_750a1a
.text segment byte public use32 'CODE'
_WorldDeInitAtomicExt:
mov eax, dword ptr ds:[unk_c925a8]
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
push edi
mov esi, dword ptr [ebx + 064h]
lea edi, [ebx + 064h]
cmp esi, edi
lea ebp, [eax + ebx*1]
je short loc_750a1a
loc_7509ca:
mov ecx, dword ptr [esi - 4]
lea eax, [esi - 0Ch]
mov esi, dword ptr [esi]
test ecx, ecx
je short loc_750a16
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_750a16
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [eax + 0Ch]
push eax
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 4], edx
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9259c]
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_750a16:
cmp esi, edi
jne short loc_7509ca
loc_750a1a:
mov eax, dword ptr [ebp + 4]
pop edi
mov dword ptr [ebx + 010h], eax
pop esi
mov eax, ebx
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
