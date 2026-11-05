.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9a6f0:byte
public _Z10RwErrorSetP7RwError
public loc_808856
public loc_80885b
public loc_808870
public loc_808874
.text segment byte public use32 'CODE'
_Z10RwErrorSetP7RwError:
mov ecx, dword ptr ds:[unk_c9a6f0]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
cmp dword ptr [ecx + edx*1], 0
jne short loc_808870
mov eax, dword ptr [ecx + edx*1 + 4]
mov esi, 080000000h
cmp eax, esi
mov eax, dword ptr [esp + 8]
jne short loc_808874
push edi
mov edi, dword ptr [eax + 4]
db 085h,0FEh ; test esi, edi
pop edi
je short loc_808856
mov dword ptr [ecx + edx*1], 0
jmp short loc_80885b
loc_808856:
mov esi, dword ptr [eax]
mov dword ptr [ecx + edx*1], esi
loc_80885b:
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr ds:[unk_c9a6f0]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + edx*1 + 4], ecx
pop esi
ret
loc_808870:
mov eax, dword ptr [esp + 8]
loc_808874:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
