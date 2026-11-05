.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e48a0:byte
public _ZN10CStreaming12RenderEntityEP5CLinkIP7CEntityE
public loc_40970d
.text segment byte public use32 'CODE'
_ZN10CStreaming12RenderEntityEP5CLinkIP7CEntityE:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_40970d
mov ecx, dword ptr ds:[unk_8e48a0]
cmp eax, ecx
je short loc_40970d
mov edx, dword ptr [eax + 8]
push esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov edx, dword ptr [eax + 4]
mov esi, dword ptr [eax + 8]
mov dword ptr [edx + 8], esi
mov edx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [eax + 4], ecx
mov dword ptr [ecx + 8], eax
mov dword ptr ds:[unk_8e48a0], eax
pop esi
loc_40970d:
ret
db 090h,090h
.text ends
end
