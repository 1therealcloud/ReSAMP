.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CProfile14ms_aBarColoursE:byte
extern _ZN8CProfile15ms_afMaxEndTimeE:byte
extern _ZN8CProfile17ms_pProfileStringE:byte
extern _ZN8CProfile22ms_afMaxCumulativeTimeE:byte
extern aCollision:byte
extern aFrameRate:byte
extern aPedAi:byte
extern aPhysics:byte
extern aProcessingTime:byte
extern aRenderingTime:byte
extern aTotal:byte
extern unk_b7451c:byte
extern unk_b74520:byte
extern unk_b74524:byte
extern unk_b74528:byte
extern unk_b7452c:byte
extern unk_b74530:byte
extern unk_b7453c:byte
extern unk_b74540:byte
extern unk_b74544:byte
extern unk_b74548:byte
extern unk_b7454c:byte
public _ZN8CProfile10InitialiseEv
.text segment byte public use32 'CODE'
_ZN8CProfile10InitialiseEv:
push edi
xor eax, eax
mov ecx, 7
mov edi, offset _ZN8CProfile22ms_afMaxCumulativeTimeE
rep stosd
mov ecx, 7
mov edi, offset _ZN8CProfile15ms_afMaxEndTimeE
rep stosd
mov dword ptr ds:[_ZN8CProfile17ms_pProfileStringE], offset aFrameRate
mov dword ptr ds:[unk_b7451c], offset aPhysics
mov dword ptr ds:[unk_b74520], offset aCollision
mov dword ptr ds:[unk_b74524], offset aPedAi
mov dword ptr ds:[unk_b74528], offset aProcessingTime
mov dword ptr ds:[unk_b7452c], offset aRenderingTime
mov dword ptr ds:[unk_b74530], offset aTotal
mov dword ptr ds:[_ZN8CProfile14ms_aBarColoursE], 0FFFF7F00h
mov dword ptr ds:[unk_b7453c], 0FFFFFF00h
mov dword ptr ds:[unk_b74540], 0FF0000FFh
mov dword ptr ds:[unk_b74544], 0FF00FF00h
mov dword ptr ds:[unk_b74548], 0FFFF0000h
mov dword ptr ds:[unk_b7454c], 0FFFFFFFFh
pop edi
ret
db 090h
.text ends
end
