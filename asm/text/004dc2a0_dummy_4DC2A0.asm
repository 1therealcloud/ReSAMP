.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__CloseHandle@4:byte
public dummy_4DC2A0
.text segment byte public use32 'CODE'
dummy_4DC2A0:
mov eax, dword ptr [ecx + 4]
push eax
mov byte ptr [ecx + 0Ch], 0
call dword ptr ds:[__imp__CloseHandle@4]
ret
db 090h
.text ends
end
