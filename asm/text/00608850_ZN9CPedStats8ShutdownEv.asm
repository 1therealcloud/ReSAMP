.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPedStats13ms_apPedStatsE:byte
extern _ZdaPv:near
public _ZN9CPedStats8ShutdownEv
.text segment byte public use32 'CODE'
_ZN9CPedStats8ShutdownEv:
mov eax, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
push eax
call near ptr _ZdaPv
pop ecx
ret
db 090h,090h,090h
.text ends
end
