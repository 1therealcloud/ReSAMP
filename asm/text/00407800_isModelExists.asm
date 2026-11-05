.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e4ccc:byte
public _isModelExists
.text segment byte public use32 'CODE'
_isModelExists:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*4]
mov ecx, dword ptr [eax*4 + unk_8e4ccc]
test ecx, ecx
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
