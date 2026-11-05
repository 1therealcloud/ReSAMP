.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__QueryPerformanceCounter@4:byte
extern _renderStartTimeLow:byte
public _ZN6CTimer22GetCurrentTimeInCyclesEv
.text segment byte public use32 'CODE'
_ZN6CTimer22GetCurrentTimeInCyclesEv:
sub esp, 8
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
call dword ptr ds:[__imp__QueryPerformanceCounter@4]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
sub eax, dword ptr ds:[_renderStartTimeLow]
add esp, 8
ret
db 090h,090h,090h,090h
.text ends
end
