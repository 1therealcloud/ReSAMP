.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CStreaming__ms_memoryUsed:byte
extern _ZN10CStreaming18ms_memoryAvailableE:byte
extern _ZN10CStreaming20RemoveLeastUsedModelEj:near
extern _ZN10CStreaming27DeleteRwObjectsBehindCameraEi:near
public _ZN10CStreaming12MakeSpaceForEi
public loc_40e136
public loc_40e155
public loc_40e157
.text segment byte public use32 'CODE'
_ZN10CStreaming12MakeSpaceForEi:
mov eax, dword ptr ds:[_ZN10CStreaming18ms_memoryAvailableE]
mov ecx, dword ptr ds:[CStreaming__ms_memoryUsed]
push esi
mov esi, dword ptr [esp + 8]
sub eax, esi
cmp ecx, eax
jb short loc_40e155
loc_40e136:
push 020h
call near ptr _ZN10CStreaming20RemoveLeastUsedModelEj
add esp, 4
test al, al
je short loc_40e157
mov ecx, dword ptr ds:[_ZN10CStreaming18ms_memoryAvailableE]
mov eax, dword ptr ds:[CStreaming__ms_memoryUsed]
sub ecx, esi
cmp eax, ecx
jae short loc_40e136
loc_40e155:
pop esi
ret
loc_40e157:
mov edx, dword ptr ds:[_ZN10CStreaming18ms_memoryAvailableE]
sub edx, esi
pop esi
mov dword ptr [esp + 4], edx
jmp near ptr _ZN10CStreaming27DeleteRwObjectsBehindCameraEi
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
