.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV22CEventEditableResponse:byte
public _ZN22CEventEditableResponseC2Ev
.text segment byte public use32 'CODE'
_ZN22CEventEditableResponseC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
mov dword ptr [eax], offset _ZTV22CEventEditableResponse
mov byte ptr [eax + 0Ch], 1
mov word ptr [eax + 0Eh], 0C8h
mov word ptr [eax + 010h], 0FFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
