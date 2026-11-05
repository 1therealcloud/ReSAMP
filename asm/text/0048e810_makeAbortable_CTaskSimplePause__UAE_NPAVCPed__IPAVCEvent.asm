.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public ?makeAbortable@CTaskSimplePause@@UAE_NPAVCPed@@IPAVCEvent@@@Z
.text segment byte public use32 'CODE'
?makeAbortable@CTaskSimplePause@@UAE_NPAVCPed@@IPAVCEvent@@@Z:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 8], eax
mov al, 1
mov dword ptr [ecx + 0Ch], 0FFFFFFFFh
mov byte ptr [ecx + 010h], al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
