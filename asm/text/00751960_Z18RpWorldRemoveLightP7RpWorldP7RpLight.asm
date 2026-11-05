.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9259c:byte
extern unk_c925b0:byte
public _Z18RpWorldRemoveLightP7RpWorldP7RpLight
public loc_75197c
public loc_7519be
.text segment byte public use32 'CODE'
_Z18RpWorldRemoveLightP7RpWorldP7RpLight:
mov eax, dword ptr ds:[unk_c925b0]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
push edi
lea edi, [ebx + 02Ch]
mov dword ptr [eax + ebx*1], 0
mov esi, dword ptr [edi]
cmp esi, edi
je short loc_7519be
loc_75197c:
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
jne short loc_75197c
loc_7519be:
mov eax, dword ptr [ebx + 038h]
mov ecx, dword ptr [ebx + 034h]
pop edi
pop esi
mov dword ptr [eax], ecx
mov edx, dword ptr [ebx + 034h]
mov eax, dword ptr [ebx + 038h]
pop ebx
mov dword ptr [edx + 4], eax
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
