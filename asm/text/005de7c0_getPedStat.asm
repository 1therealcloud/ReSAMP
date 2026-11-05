.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPedStats13ms_apPedStatsE:byte
public getPedStat
.text segment byte public use32 'CODE'
getPedStat:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
imul eax, eax, 034h
add eax, ecx
ret
.text ends
end
