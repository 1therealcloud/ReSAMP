.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9bc58:byte
public _Z17_rwResourcesPurgev
public loc_807e7d
public loc_807e8d
public loc_807e92
.text segment byte public use32 'CODE'
_Z17_rwResourcesPurgev:
mov edx, dword ptr ds:[unk_c9bc58]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov ecx, dword ptr [edx + eax*1 + 024h]
mov eax, dword ptr [edx + eax*1 + 020h]
mov edx, dword ptr [eax]
cmp edx, eax
je short loc_807e92
cmp dword ptr [ecx], ecx
jne short loc_807e7d
mov dword ptr [ecx], edx
mov dword ptr [edx + 4], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov dword ptr [edx], ecx
jmp short loc_807e8d
loc_807e7d:
mov esi, dword ptr [ecx + 4]
mov dword ptr [esi], edx
mov dword ptr [edx + 4], esi
mov edx, dword ptr [eax + 4]
mov dword ptr [edx], ecx
mov dword ptr [ecx + 4], edx
loc_807e8d:
mov dword ptr [eax], eax
mov dword ptr [eax + 4], eax
loc_807e92:
mov edx, dword ptr ds:[unk_c9bc58]
mov esi, dword ptr ds:[_RwEngineInstance]
mov dword ptr [edx + esi*1 + 024h], eax
mov eax, dword ptr ds:[unk_c9bc58]
mov edx, dword ptr ds:[_RwEngineInstance]
pop esi
mov dword ptr [eax + edx*1 + 020h], ecx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9bc58]
mov dword ptr [ecx + eax*1 + 8], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
