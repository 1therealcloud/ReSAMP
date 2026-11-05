.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DeleteCriticalSection@4:byte
public dummy_4F11E0
.text segment byte public use32 'CODE'
dummy_4F11E0:
add ecx, 038h
push ecx
call dword ptr ds:[__imp__DeleteCriticalSection@4]
ret
db 090h,090h,090h,090h,090h
.text ends
end
