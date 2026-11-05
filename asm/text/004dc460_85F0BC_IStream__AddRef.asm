.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__InterlockedIncrement@4:byte
public _85F0BC_IStream__AddRef
.text segment byte public use32 'CODE'
_85F0BC_IStream__AddRef:
mov eax, dword ptr [esp + 4]
add eax, 024h
mov dword ptr [esp + 4], eax
jmp dword ptr ds:[__imp__InterlockedIncrement@4]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
