.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwResourcesFreeResEntry:near
extern unk_c9259c:byte
extern unk_c925a8:byte
public _RpWorldRemoveAtomic
public loc_750fdf
public loc_750fe9
public loc_751035
public loc_751039
.text segment byte public use32 'CODE'
_RpWorldRemoveAtomic:
mov eax, dword ptr ds:[unk_c925a8]
push ebx
push esi
mov esi, dword ptr [esp + 010h]
push edi
lea ebx, [eax + esi*1]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_750fdf
push eax
call near ptr _RwResourcesFreeResEntry
add esp, 4
loc_750fdf:
lea edi, [esi + 064h]
mov esi, dword ptr [esi + 064h]
cmp esi, edi
je short loc_751039
loc_750fe9:
mov ecx, dword ptr [esi - 4]
lea eax, [esi - 0Ch]
mov esi, dword ptr [esi]
test ecx, ecx
je short loc_751035
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_751035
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
loc_751035:
cmp esi, edi
jne short loc_750fe9
loc_751039:
mov eax, dword ptr [esp + 010h]
pop edi
mov dword ptr [ebx], 0
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
