.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9259c:byte
public _WorldDeInitLightExt
public loc_750d41
public loc_750d83
.text segment byte public use32 'CODE'
_WorldDeInitLightExt:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov esi, dword ptr [ebx + 02Ch]
lea edi, [ebx + 02Ch]
cmp esi, edi
je short loc_750d83
loc_750d41:
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
lea eax, [esi - 0Ch]
mov esi, dword ptr [esi]
mov dword ptr [ecx], edx
push eax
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
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0148h]
add esp, 8
cmp esi, edi
jne short loc_750d41
loc_750d83:
pop edi
mov eax, ebx
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
