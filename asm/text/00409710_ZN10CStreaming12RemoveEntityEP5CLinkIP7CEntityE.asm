.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e48a0:byte
extern unk_965508:byte
extern unk_965510:byte
public _ZN10CStreaming12RemoveEntityEP5CLinkIP7CEntityE
public loc_40972b
public loc_40975b
.text segment byte public use32 'CODE'
_ZN10CStreaming12RemoveEntityEP5CLinkIP7CEntityE:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_40975b
mov ecx, dword ptr ds:[unk_8e48a0]
cmp eax, ecx
jne short loc_40972b
mov ecx, dword ptr [ecx + 4]
mov dword ptr ds:[unk_8e48a0], ecx
loc_40972b:
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr ds:[unk_965510]
mov dword ptr [eax + 8], edx
mov ecx, dword ptr ds:[unk_965510]
mov dword ptr [ecx + 4], eax
mov dword ptr [eax + 4], offset unk_965508
mov dword ptr ds:[unk_965510], eax
loc_40975b:
ret
db 090h,090h,090h,090h
.text ends
end
