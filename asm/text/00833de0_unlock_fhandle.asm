.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LeaveCriticalSection@4:byte
extern unk_c9c300:byte
public __unlock_fhandle
.text segment byte public use32 'CODE'
__unlock_fhandle:
mov eax, dword ptr [esp + 4]
mov ecx, eax
and eax, 01Fh
sar ecx, 5
mov ecx, dword ptr [ecx*4 + unk_c9c300]
lea eax, [eax + eax*8]
lea eax, [ecx + eax*4 + 0Ch]
push eax
call dword ptr ds:[__imp__LeaveCriticalSection@4]
ret
.text ends
end
