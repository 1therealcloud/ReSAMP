.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskComplexEvasiveDiveAndGetUp@@UAE@XC:near
extern ??_7CTaskComplexDiveFromAttachedEntityAndGetUp@@6B@:byte
public ??1CTaskComplexDiveFromAttachedEntityAndGetUp@@UAE@XZ
.text segment byte public use32 'CODE'
??1CTaskComplexDiveFromAttachedEntityAndGetUp@@UAE@XZ:
mov dword ptr [ecx], offset ??_7CTaskComplexDiveFromAttachedEntityAndGetUp@@6B@
jmp near ptr ??1CTaskComplexEvasiveDiveAndGetUp@@UAE@XC
db 090h,090h,090h,090h,090h
.text ends
end
