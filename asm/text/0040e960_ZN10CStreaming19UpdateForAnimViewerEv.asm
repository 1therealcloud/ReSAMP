.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CStreaming__ms_memoryUsed:byte
extern _ZN10CStreaming19LoadRequestedModelsEv:near
extern _ZN10CStreaming21ms_numModelsRequestedE:byte
extern _ZN10CStreaming22AddModelsToRequestListERK7CVectorj:near
extern aRequestedDMemo:byte
extern gString:byte
extern sprintf:near
public _ZN10CStreaming19UpdateForAnimViewerEv
.text segment byte public use32 'CODE'
_ZN10CStreaming19UpdateForAnimViewerEv:
sub esp, 0Ch
db 08Dh,044h,024h,00h ; lea eax, [esp]
push 0
push eax
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 0
call near ptr _ZN10CStreaming22AddModelsToRequestListERK7CVectorj
call near ptr _ZN10CStreaming19LoadRequestedModelsEv
mov ecx, dword ptr ds:[CStreaming__ms_memoryUsed]
mov eax, dword ptr ds:[_ZN10CStreaming21ms_numModelsRequestedE]
lea edx, [ecx + ecx*1]
push edx
push eax
push offset aRequestedDMemo
push offset gString
call near ptr sprintf
add esp, 024h
ret
db 090h
.text ends
end
