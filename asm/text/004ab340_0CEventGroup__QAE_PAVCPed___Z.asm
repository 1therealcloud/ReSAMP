.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV11CEventGroup:byte
public ??0CEventGroup@@QAE@PAVCPed@@@Z
.text segment byte public use32 'CODE'
??0CEventGroup@@QAE@PAVCPed@@@Z:
mov eax, dword ptr [esp + 4]
mov edx, ecx
push edi
mov dword ptr [edx + 4], eax
xor eax, eax
lea edi, [edx + 0Ch]
mov ecx, 010h
mov dword ptr [edx], offset _ZTV11CEventGroup
mov dword ptr [edx + 8], 0
rep stosd
mov eax, edx
pop edi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
