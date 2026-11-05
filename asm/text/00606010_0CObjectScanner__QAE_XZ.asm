.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CObjectScanner@@6B@:byte
public ??0CObjectScanner@@QAE@XZ
.text segment byte public use32 'CODE'
??0CObjectScanner@@QAE@XZ:
mov edx, ecx
push edi
mov dword ptr [edx + 4], 0
mov dword ptr [edx + 8], 0
xor eax, eax
lea edi, [edx + 0Ch]
mov ecx, 010h
rep stosd
mov dword ptr [edx + 04Ch], eax
mov dword ptr [edx + 8], 010h
mov dword ptr [edx], offset ??_7CObjectScanner@@6B@
mov eax, edx
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
