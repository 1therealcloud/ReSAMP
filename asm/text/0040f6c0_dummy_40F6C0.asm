.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_40F6C0
.text segment byte public use32 'CODE'
dummy_40F6C0:
movsx eax, word ptr [ecx + 4]
mov ecx, dword ptr [ecx + 01Ch]
lea eax, [eax + eax*4]
lea edx, [ecx + eax*2 + 3]
mov eax, dword ptr [esp + 4]
and edx, 0FFFFFFFCh
mov dword ptr [edx], eax
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
